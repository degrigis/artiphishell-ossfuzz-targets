// sqlite_analyze_fuzzer.c

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "sqlite3.h"

#define MAX_SQL_INPUT_SIZE 4096

// Initialize the SQLite database with tables and indexes
int initialize_database(sqlite3 *db) {
    char *err_msg = NULL;
    const char *init_sql =
        "CREATE TABLE t1(a INTEGER, b INTEGER);"
        "CREATE INDEX t1_idx1 ON t1(a);"
        "CREATE INDEX t1_idx2 ON t1(b);"
        "INSERT INTO t1 VALUES(1, 2), (3, 4), (5, 6);"
        "CREATE TABLE t2(x TEXT, y TEXT);"
        "CREATE INDEX t2_idx1 ON t2(x);"
        "CREATE INDEX t2_idx2 ON t2(y);"
        "INSERT INTO t2 VALUES('foo', 'bar'), ('hello', 'world');";

    int rc = sqlite3_exec(db, init_sql, 0, 0, &err_msg);
    if (rc != SQLITE_OK) {
        fprintf(stderr, "Failed to initialize database: %s\n", err_msg);
        sqlite3_free(err_msg);
        return rc;
    }
    return SQLITE_OK;
}

// The LLVMFuzzerTestOneInput function required by libFuzzer
int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    sqlite3 *db;
    int rc;

    // Open an in-memory SQLite database
    rc = sqlite3_open(":memory:", &db);
    if (rc != SQLITE_OK) {
        // Cannot open database; return 0 to continue fuzzing
        return 0;
    }

    // Initialize the database
    if (initialize_database(db) != SQLITE_OK) {
        sqlite3_close(db);
        return 0;
    }

    // Ensure the input is null-terminated and within the buffer size
    size_t input_size = size > MAX_SQL_INPUT_SIZE ? MAX_SQL_INPUT_SIZE : size;
    char *input_sql = (char *)malloc(input_size + 1);
    if (!input_sql) {
        sqlite3_close(db);
        return 0;
    }
    memcpy(input_sql, data, input_size);
    input_sql[input_size] = '\0';

    // Use the input data to construct an ANALYZE command
    char analyze_sql[MAX_SQL_INPUT_SIZE + 16];
    snprintf(analyze_sql, sizeof(analyze_sql), "ANALYZE %s;", input_sql);

    // Execute the ANALYZE command
    char *err_msg = NULL;
    rc = sqlite3_exec(db, analyze_sql, 0, 0, &err_msg);
    if (rc != SQLITE_OK) {
        // Handle errors silently; libFuzzer will detect crashes
        sqlite3_free(err_msg);
    }

    // Optional: Execute the input directly as SQL statements (uncomment to use)
    /*
    rc = sqlite3_exec(db, input_sql, 0, 0, &err_msg);
    if (rc != SQLITE_OK) {
        sqlite3_free(err_msg);
    }
    */

    // Clean up
    free(input_sql);
    sqlite3_close(db);
    return 0;
}
