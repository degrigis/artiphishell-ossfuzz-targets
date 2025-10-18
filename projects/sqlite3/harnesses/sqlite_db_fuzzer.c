#include <sqlite3.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

// This function will be called by the fuzzer with random data.
int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
    // Create an SQLite database from the fuzzer input (interpreted as a file).
    sqlite3 *db;
    sqlite3_open(":memory:", &db);  // Open an in-memory database.

    // Create a temporary file with the fuzzed input.
    const char* db_filename = "/tmp/fuzzed_db.sqlite";
    FILE* file = fopen(db_filename, "wb");
    if (file) {
        fwrite(data, 1, size, file);
        fclose(file);

        // Try to load the file into SQLite3 as a database.
        sqlite3 *db_from_file;
        sqlite3_open(db_filename, &db_from_file);

        // Perform a simple query on the database to trigger internal reads.
        char *errMsg = NULL;
        sqlite3_exec(db_from_file, "SELECT name FROM sqlite_master WHERE type='table';", NULL, NULL, &errMsg);

        // Clean up.
        sqlite3_free(errMsg);
        sqlite3_close(db_from_file);
    }

    sqlite3_close(db);  // Clean up in-memory database.

    return 0;
}
