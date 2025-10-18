#include <stdio.h>
#include <sqlite3.h>
#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>

// Initialize an in-memory SQLite database
static sqlite3 *init_db() {
    sqlite3 *db;
    if (sqlite3_open(":memory:", &db) != SQLITE_OK) {
        return NULL;
    }
    return db;
}

// Callback function to handle result rows
static int callback(void *NotUsed, int argc, char **argv, char **azColName) {
    // Iterate over each column and print the value (to simulate real work)
    for (int i = 0; i < argc; i++) {
        if (argv[i]) {
            printf("%s = %s\n", azColName[i], argv[i]);
        } else {
            printf("%s = NULL\n", azColName[i]);
        }
    }
    return 0;
}

// Function to fuzz prepared statements
static void fuzz_prepared_statement(sqlite3 *db, const char *sql) {
    sqlite3_stmt *stmt;
    const char *tail = NULL;
    int rc = sqlite3_prepare_v2(db, sql, -1, &stmt, &tail);

    if (rc == SQLITE_OK && stmt) {
        // Try to step through the prepared statement
        while ((rc = sqlite3_step(stmt)) == SQLITE_ROW) {
            // Optionally handle result rows if needed
        }
    }

    // Finalize the statement to release resources
    sqlite3_finalize(stmt);
}

// Fuzzing target function
int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    sqlite3 *db = init_db();
    if (!db) {
        return 0; // Skip if the database failed to open
    }

    // Copy the fuzz data into a null-terminated string
    char *sql = (char *)malloc(size + 1);
    if (!sql) {
        sqlite3_close(db);
        return 0;
    }
    memcpy(sql, data, size);
    sql[size] = '\0';

    // Simulate a transaction block
    sqlite3_exec(db, "BEGIN TRANSACTION;", NULL, NULL, NULL);

    // Execute fuzzed SQL using both direct exec and prepared statement
    fuzz_prepared_statement(db, sql);

    // Execute normal sqlite3_exec with a callback
    char *errMsg = NULL;
    sqlite3_exec(db, sql, callback, 0, &errMsg);

    // Optionally rollback or commit the transaction based on fuzz data
    if (size > 0 && data[0] % 2 == 0) {
        sqlite3_exec(db, "COMMIT;", NULL, NULL, NULL);
    } else {
        sqlite3_exec(db, "ROLLBACK;", NULL, NULL, NULL);
    }

    // Clean up resources
    if (errMsg) {
        sqlite3_free(errMsg);
    }
    free(sql);
    sqlite3_close(db);

    return 0;
}
