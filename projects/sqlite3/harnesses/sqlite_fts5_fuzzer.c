#include <sqlite3.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include <limits.h>


//extern int sqlite3_fts5_init(sqlite3*, char**, const sqlite3_api_routines *);
//extern int sqlite3Fts5Init(sqlite3 *db);

int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
    sqlite3 *db;
    char *errMsg = 0;
    int rc;

    //sqlite3_auto_extension((void (*)(void))sqlite3_fts5_init);

    // Open an in-memory database
    rc = sqlite3_open(":memory:", &db);
    if (rc != SQLITE_OK) {
        fprintf(stderr, "Cannot open database: %s\n", sqlite3_errmsg(db));
        sqlite3_close(db);
        return 0;
    }

    //sqlite3Fts5Init(db);

    // If we have input data, use it as the query
    // Otherwise use the known-bad query
    const char *query;
    char *sqlQuery = NULL;
    
    sqlQuery = (char*)malloc(size + 1);
    if (!sqlQuery) {
        sqlite3_close(db);
        return 0;
    }
    memcpy(sqlQuery, data, size);
    sqlQuery[size] = '\0';
    query = sqlQuery;

	fprintf(stderr, "Executing query: %s\n", query);
    // Execute the query
    rc = sqlite3_exec(db, query, 0, 0, &errMsg);
    
    // Clean up
    if (errMsg) sqlite3_free(errMsg);
    if (sqlQuery) free(sqlQuery);
    sqlite3_close(db);

    return 0;
}

