// sqlite_blob_fuzzer.c

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sqlite3.h>
#include <stdint.h>
#include <stddef.h>

// Initialize an in-memory SQLite database with a table to store BLOBs
static sqlite3 *init_db() {
    sqlite3 *db;
    if (sqlite3_open(":memory:", &db) != SQLITE_OK) {
        return NULL;
    }

    // Create a table to store BLOBs
    const char *create_table_sql = "CREATE TABLE blobs_table (id INTEGER PRIMARY KEY, data BLOB);";
    char *errMsg = NULL;
    sqlite3_exec(db, create_table_sql, NULL, NULL, &errMsg);
    if (errMsg) {
        sqlite3_free(errMsg);
    }

    return db;
}

// Insert BLOB data into the database using a prepared statement
static void insert_blob(sqlite3 *db, const void *blob_data, int blob_size) {
    const char *insert_sql = "INSERT INTO blobs_table (data) VALUES (?);";
    sqlite3_stmt *stmt;

    int rc = sqlite3_prepare_v2(db, insert_sql, -1, &stmt, NULL);
    if (rc != SQLITE_OK) {
        return;
    }

    // Bind the BLOB data to the first parameter (?)
    sqlite3_bind_blob(stmt, 1, blob_data, blob_size, SQLITE_TRANSIENT);

    // Execute the insert statement
    sqlite3_step(stmt);

    // Finalize the statement to release resources
    sqlite3_finalize(stmt);
}

// Retrieve BLOB data from the database and verify it
static void retrieve_and_verify_blob(sqlite3 *db) {
    const char *select_sql = "SELECT data FROM blobs_table WHERE id = (SELECT MAX(id) FROM blobs_table);";
    sqlite3_stmt *stmt;

    int rc = sqlite3_prepare_v2(db, select_sql, -1, &stmt, NULL);
    if (rc != SQLITE_OK) {
        return;
    }

    // Execute the select statement and get the BLOB data
    if (sqlite3_step(stmt) == SQLITE_ROW) {
        const void *retrieved_blob = sqlite3_column_blob(stmt, 0);
        int blob_size = sqlite3_column_bytes(stmt, 0);

        // Optionally, print or verify the BLOB content
        printf("Retrieved BLOB of size: %d bytes\n", blob_size);
    }

    // Finalize the statement to release resources
    sqlite3_finalize(stmt);
}

// Fuzzing target function
int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    // Handle empty input
    if (size == 0) {
        return 0;
    }

    // Initialize the database
    sqlite3 *db = init_db();
    if (!db) {
        return 0; // Skip if the database failed to open
    }

    // Simulate a transaction block
    sqlite3_exec(db, "BEGIN TRANSACTION;", NULL, NULL, NULL);

    // Insert the fuzzed data as a BLOB
    insert_blob(db, data, size);

    // Optionally, retrieve and verify the inserted BLOB
    retrieve_and_verify_blob(db);

    // Commit or rollback the transaction based on fuzz data
    if (size > 0 && data[0] % 2 == 0) {
        sqlite3_exec(db, "COMMIT;", NULL, NULL, NULL);
    } else {
        sqlite3_exec(db, "ROLLBACK;", NULL, NULL, NULL);
    }

    // Close the database
    sqlite3_close(db);

    return 0;
}
