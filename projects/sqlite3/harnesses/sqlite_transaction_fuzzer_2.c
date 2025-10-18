#include <stdio.h>
#include <sqlite3.h>
#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>
#include <pthread.h>

// Threading parameters
typedef struct {
    sqlite3 *db;
    const char *sql;
} thread_args;

// Initialize an in-memory SQLite database
static sqlite3 *init_db() {
    sqlite3 *db;
    if (sqlite3_open(":memory:", &db) != SQLITE_OK) {
        return NULL;
    }
    return db;
}

// Execute SQL with callback for result rows
static int callback(void *NotUsed, int argc, char **argv, char **azColName) {
    // Basic row processing simulation
    for (int i = 0; i < argc; i++) {
        if (argv[i]) {
            printf("%s = %s\n", azColName[i], argv[i]);
        } else {
            printf("%s = NULL\n", azColName[i]);
        }
    }
    return 0;
}

// Helper function to fuzz prepared statements with parameter binding
static void fuzz_prepared_statement(sqlite3 *db, const char *sql, const uint8_t *data, size_t size) {
    sqlite3_stmt *stmt;
    const char *tail = NULL;
    int rc = sqlite3_prepare_v2(db, sql, -1, &stmt, &tail);
    
    if (rc == SQLITE_OK && stmt) {
        // Bind fuzzed data as integer, text, and blob randomly
        if (size > 0) {
            if (data[0] % 3 == 0) {
                sqlite3_bind_int(stmt, 1, (int)data[0]);
            } else if (data[0] % 3 == 1) {
                sqlite3_bind_text(stmt, 1, (const char *)data, (int)size, SQLITE_STATIC);
            } else {
                sqlite3_bind_blob(stmt, 1, data, (int)size, SQLITE_STATIC);
            }
        }

        // Execute and step through rows if any
        while ((rc = sqlite3_step(stmt)) == SQLITE_ROW) {
            // Handle row data here
        }
        sqlite3_finalize(stmt);
    }
}

// Randomly create tables, views, and indexes based on fuzz data
static void fuzz_schema(sqlite3 *db, const uint8_t *data, size_t size) {
    const char *createTableSQL = "CREATE TABLE IF NOT EXISTS fuzz_table(id INTEGER PRIMARY KEY, data BLOB);";
    const char *createIndexSQL = "CREATE INDEX IF NOT EXISTS idx_fuzz_data ON fuzz_table(data);";
    const char *createViewSQL = "CREATE VIEW IF NOT EXISTS fuzz_view AS SELECT * FROM fuzz_table;";
    const char *createTriggerSQL = "CREATE TRIGGER IF NOT EXISTS trigger_fuzz AFTER INSERT ON fuzz_table BEGIN SELECT * FROM fuzz_table; END;";
    
    sqlite3_exec(db, createTableSQL, NULL, NULL, NULL);
    if (size > 0 && data[0] % 2 == 0) {
        sqlite3_exec(db, createIndexSQL, NULL, NULL, NULL);
    }
    if (size > 1 && data[1] % 2 == 0) {
        sqlite3_exec(db, createViewSQL, NULL, NULL, NULL);
    }
    if (size > 2 && data[2] % 2 == 0) {
        sqlite3_exec(db, createTriggerSQL, NULL, NULL, NULL);
    }
}

// Threaded SQL execution to simulate concurrency
void *execute_sql_thread(void *arg) {
    thread_args *targs = (thread_args *)arg;
    char *errMsg = NULL;
    sqlite3_exec(targs->db, targs->sql, callback, 0, &errMsg);
    if (errMsg) {
        sqlite3_free(errMsg);
    }
    return NULL;
}

// Multi-threaded fuzz test with two threads
static void fuzz_multithreading(sqlite3 *db, const char *sql) {
    pthread_t thread1, thread2;
    thread_args args = { db, sql };

    pthread_create(&thread1, NULL, execute_sql_thread, &args);
    pthread_create(&thread2, NULL, execute_sql_thread, &args);

    pthread_join(thread1, NULL);
    pthread_join(thread2, NULL);
}

// Fuzzing target function
int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    sqlite3 *db = init_db();
    if (!db) {
        return 0; // Skip if the database failed to open
    }

    // Fuzz schema with randomized table/view/index creation
    fuzz_schema(db, data, size);

    // Copy fuzz data into a null-terminated string for SQL execution
    char *sql = (char *)malloc(size + 1);
    if (!sql) {
        sqlite3_close(db);
        return 0;
    }
    memcpy(sql, data, size);
    sql[size] = '\0';

    // Transaction handling
    sqlite3_exec(db, "BEGIN TRANSACTION;", NULL, NULL, NULL);

    // Fuzz prepared statements with parameter binding
    fuzz_prepared_statement(db, sql, data, size);

    // Randomly choose between executing the SQL directly or multi-threaded
    if (size > 0 && data[0] % 2 == 0) {
        fuzz_multithreading(db, sql);  // Multi-threaded SQL execution
    } else {
        char *errMsg = NULL;
        sqlite3_exec(db, sql, callback, 0, &errMsg);  // Single-threaded SQL execution
        if (errMsg) {
            sqlite3_free(errMsg);
        }
    }

    // Commit or rollback the transaction based on fuzz data
    if (size > 1 && data[1] % 2 == 0) {
        sqlite3_exec(db, "COMMIT;", NULL, NULL, NULL);
    } else {
        sqlite3_exec(db, "ROLLBACK;", NULL, NULL, NULL);
    }

    // Cleanup
    free(sql);
    sqlite3_close(db);
    return 0;
}
