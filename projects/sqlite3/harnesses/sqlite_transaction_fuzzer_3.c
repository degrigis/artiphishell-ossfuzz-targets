// llvm-harness.c

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sqlite3.h>
#include <stdint.h>
#include <stddef.h>

// Custom function to be registered with SQLite
static void custom_function(sqlite3_context *context, int argc, sqlite3_value **argv) {
    // For simplicity, just return the length of the first argument as an integer
    if (argc > 0) {
        const unsigned char *text = sqlite3_value_text(argv[0]);
        if (text) {
            sqlite3_result_int(context, strlen((const char *)text));
        } else {
            sqlite3_result_null(context);
        }
    } else {
        sqlite3_result_null(context);
    }
}

// Initialize an in-memory SQLite database with random schema
static sqlite3 *init_db(const uint8_t *data, size_t size) {
    sqlite3 *db;
    if (sqlite3_open(":memory:", &db) != SQLITE_OK) {
        return NULL;
    }

    // Register custom function
    sqlite3_create_function(db, "custom_length", 1, SQLITE_UTF8, NULL, custom_function, NULL, NULL);

    // Create a random schema based on fuzz data
    if (size > 0) {
        // Use first byte to decide number of tables (1 to 5)
        int num_tables = (data[0] % 5) + 1;
        data++;
        size--;

        for (int i = 0; i < num_tables && size > 0; i++) {
            // Generate table name
            char table_name[32];
            snprintf(table_name, sizeof(table_name), "table_%d", i);

            // Use next byte to decide number of columns (1 to 5)
            int num_columns = (data[0] % 5) + 1;
            data++;
            size--;

            // Build CREATE TABLE statement
            char create_stmt[1024];
            snprintf(create_stmt, sizeof(create_stmt), "CREATE TABLE %s (", table_name);

            for (int j = 0; j < num_columns && size > 0; j++) {
                // Generate column name
                char column_name[32];
                snprintf(column_name, sizeof(column_name), "column_%d", j);

                // Choose data type based on fuzz data
                const char *data_types[] = {"INTEGER", "TEXT", "BLOB", "REAL", "NUMERIC"};
                const char *data_type = data_types[data[0] % 5];
                data++;
                size--;

                // Append column definition
                strcat(create_stmt, column_name);
                strcat(create_stmt, " ");
                strcat(create_stmt, data_type);

                if (j < num_columns - 1) {
                    strcat(create_stmt, ", ");
                }
            }
            strcat(create_stmt, ");");

            // Execute CREATE TABLE statement
            char *errMsg = NULL;
            sqlite3_exec(db, create_stmt, NULL, NULL, &errMsg);
            if (errMsg) {
                sqlite3_free(errMsg);
            }
        }
    }

    return db;
}

// Split input data into individual SQL statements
static char **split_statements(const char *sql, int *count) {
    int capacity = 10;
    char **statements = (char **)malloc(sizeof(char *) * capacity);
    *count = 0;

    const char *start = sql;
    const char *ptr = sql;

    while (*ptr) {
        if (*ptr == ';') {
            size_t len = ptr - start + 1;
            char *stmt = (char *)malloc(len + 1);
            strncpy(stmt, start, len);
            stmt[len] = '\0';

            if (*count >= capacity) {
                capacity *= 2;
                statements = (char **)realloc(statements, sizeof(char *) * capacity);
            }
            statements[(*count)++] = stmt;

            ptr++;
            start = ptr;
        } else {
            ptr++;
        }
    }

    // Add the last statement if any
    if (start != ptr) {
        size_t len = ptr - start;
        char *stmt = (char *)malloc(len + 1);
        strncpy(stmt, start, len);
        stmt[len] = '\0';

        if (*count >= capacity) {
            capacity *= 2;
            statements = (char **)realloc(statements, sizeof(char *) * capacity);
        }
        statements[(*count)++] = stmt;
    }

    return statements;
}

// Fuzzing target function
int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    // Handle empty input
    if (size == 0) {
        return 0;
    }

    // Initialize the database with a random schema
    sqlite3 *db = init_db(data, size);
    if (!db) {
        return 0; // Skip if the database failed to open
    }

    // Advance data pointer past schema initialization
    // For simplicity, assume we consumed half of the data
    size_t consumed = size / 2;
    data += consumed;
    size -= consumed;

    // Copy the remaining fuzz data into a null-terminated string
    char *sql_input = (char *)malloc(size + 1);
    if (!sql_input) {
        sqlite3_close(db);
        return 0;
    }
    memcpy(sql_input, data, size);
    sql_input[size] = '\0';

    // Split the input into individual SQL statements
    int stmt_count = 0;
    char **statements = split_statements(sql_input, &stmt_count);

    // Randomly decide to begin a transaction
    if (size > 0 && data[0] % 2 == 0) {
        sqlite3_exec(db, "BEGIN TRANSACTION;", NULL, NULL, NULL);
    }

    // Execute each statement
    for (int i = 0; i < stmt_count; i++) {
        char *stmt = statements[i];

        // Randomly decide to use prepared statements or direct exec
        if (data[i % size] % 2 == 0) {
            // Use prepared statement with parameter binding
            sqlite3_stmt *pStmt;
            const char *tail = NULL;
            int rc = sqlite3_prepare_v2(db, stmt, -1, &pStmt, &tail);

            if (rc == SQLITE_OK && pStmt) {
                // Bind parameters if any '?' placeholders are present
                int param_count = sqlite3_bind_parameter_count(pStmt);
                for (int j = 1; j <= param_count; j++) {
                    // Bind integer values from fuzz data
                    int value = data[(i + j) % size];
                    sqlite3_bind_int(pStmt, j, value);
                }

                // Execute the prepared statement
                while ((rc = sqlite3_step(pStmt)) == SQLITE_ROW) {
                    // Optionally process result rows
                }
                sqlite3_finalize(pStmt);
            }
        } else {
            // Use sqlite3_exec with error handling
            char *errMsg = NULL;
            sqlite3_exec(db, stmt, NULL, NULL, &errMsg);
            if (errMsg) {
                sqlite3_free(errMsg);
            }
        }

        free(stmt);
    }

    // Randomly decide to commit or rollback
    if (size > 1 && data[1] % 2 == 0) {
        sqlite3_exec(db, "COMMIT;", NULL, NULL, NULL);
    } else {
        sqlite3_exec(db, "ROLLBACK;", NULL, NULL, NULL);
    }

    // Clean up
    free(statements);
    free(sql_input);
    sqlite3_close(db);

    return 0;
}
