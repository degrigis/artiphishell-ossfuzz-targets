#include <sqlite3.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/types.h>

// This function will be called by the fuzzer with random data.
int LLVMFuzzerTestOneInput(const u_int8_t* data, size_t size) {
    // Ensure the data is null-terminated to treat it as a valid SQL query.
    char *sqlQuery = (char*)malloc(size + 1);
    if (!sqlQuery) return 0;

    memcpy(sqlQuery, data, size);
    sqlQuery[size] = '\0';  // Null-terminate the query.

    sqlite3 *db;
    sqlite3_open(":memory:", &db);  // Open an in-memory SQLite database.

    char *errMsg = 0;;
    sqlite3_exec(db, sqlQuery, 0, 0, &errMsg);  // Execute the query.

    // Clean up.
    sqlite3_free(errMsg);
    sqlite3_close(db);
    free(sqlQuery);

    return 0;
}
