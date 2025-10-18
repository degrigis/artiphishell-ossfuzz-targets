#include <stdio.h>
#include <sqlite3.h>
#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>

#define CHECK_SQLITE_OK(rc) assert((rc) == SQLITE_OK)
#define CHECK_SQLITE_DONE(rc) assert((rc) == SQLITE_DONE)

static char* err_msg = NULL;

void print_sqlite_stmt(sqlite3_stmt *stmt) {
    const char *expanded_sql = sqlite3_expanded_sql(stmt);
    if (expanded_sql) {
        //fprintf(stderr, "Expanded SQL: %s\n", expanded_sql);
        sqlite3_free((void*)expanded_sql);  // Free the string allocated by sqlite3_expanded_sql
    } else {
        //fprintf(stderr, "Failed to get expanded SQL\n");
        return;
    }
}

// Function to execute raw SQL statements
void exec_sql(sqlite3 *db, const char* sqlQuery) {
    int rc = sqlite3_exec(db, sqlQuery, 0, 0, &err_msg); 
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "SQL error: %s\n", err_msg);
        sqlite3_free(err_msg);
        err_msg = NULL;
    }
}

static int circle_query_callback(sqlite3_rtree_query_info *pInfo) {
    // Get the center (x, y) and radius from the SQL function arguments
    double cx = pInfo->aParam[0]; // Circle center X
    double cy = pInfo->aParam[1]; // Circle center Y
    double radius = pInfo->aParam[2]; // Circle radius

    // Get the bounding box of the R*Tree entry being tested
    double minX = pInfo->aCoord[0];
    double maxX = pInfo->aCoord[1];
    double minY = pInfo->aCoord[2];
    double maxY = pInfo->aCoord[3];

    // Check if the bounding box overlaps with the circle
    double nearestX = (cx < minX) ? minX : (cx > maxX) ? maxX : cx;
    double nearestY = (cy < minY) ? minY : (cy > maxY) ? maxY : cy;

    // Calculate distance from circle center to the nearest point on the bounding box
    double distSquared = (nearestX - cx) * (nearestX - cx) + (nearestY - cy) * (nearestY - cy);

    return SQLITE_OK;
}

// Register the custom circle() function with SQLite
static void register_circle_function(sqlite3 *db) {
    int rc = sqlite3_rtree_query_callback(
        db,
        "circle",         // Function name used in SQL (e.g., circle(x, y, radius))
        circle_query_callback,  // Callback function
        NULL,             // Context (optional)
        NULL              // Destructor (optional)
    );
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to register circle query callback\n");
    }
}

// Function to perform a SELECT query with a circle spatial match using fuzz data
void fuzz_select_rtree_circle(sqlite3 *db, const uint8_t *data, size_t size) {
    if (size < 3 * sizeof(float)) {
        // Not enough data for x, y, and radius of the circle
        return;
    }

    const char *select_sql = "SELECT id FROM rtree_idx WHERE id MATCH circle(?, ?, ?);";
    sqlite3_stmt *stmt;

    // Prepare the SELECT SQL statement
    int rc = sqlite3_prepare_v2(db, select_sql, -1, &stmt, NULL);
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to prepare select-circle statement\n");
        char *err_msg = sqlite3_errmsg(db);
        //fprintf(stderr, "Error message: %s\n", err_msg);
        return;
    }

    // Extract fuzz data for the circle parameters (x, y, radius)
    float x, y, radius;
    memcpy(&x, data, sizeof(float));
    memcpy(&y, data + sizeof(float), sizeof(float));
    memcpy(&radius, data + 2 * sizeof(float), sizeof(float));

    // Ensure radius is positive
    if (radius < 0) {
        radius = -radius;
    }

    // Bind the extracted values to the SELECT statement
    sqlite3_bind_double(stmt, 1, x);
    sqlite3_bind_double(stmt, 2, y);
    sqlite3_bind_double(stmt, 3, radius);

    // Print the expanded SQL statement for debugging
    //print_sqlite_stmt(stmt);

    // Execute the SELECT query and fetch results
    rc = sqlite3_step(stmt);
    while (rc == SQLITE_ROW) {
        int id = sqlite3_column_int(stmt, 0);
        printf("Fetched id: %d\n", id);
        rc = sqlite3_step(stmt);
    }

    if (rc != SQLITE_DONE) {
        //fprintf(stderr, "Failed to complete SELECT query | Error: %d\n", rc);
    }

    // Finalize the statement to release resources
    rc = sqlite3_finalize(stmt);
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to finalize select statement | Error: %d\n", rc);
        char *err_msg = sqlite3_errmsg(db);
        //fprintf(stderr, "Error message: %s\n", err_msg);
    }
}

// Function to delete a record from the R*Tree using fuzz data
void fuzz_delete_rtree_table(sqlite3 *db, const uint8_t *data, size_t size) {
    if (size < sizeof(int)) {
        // Not enough data for an id
        return;
    }

    const char *delete_sql = "DELETE FROM rtree_idx WHERE id = ?;";
    sqlite3_stmt *stmt;

    // Prepare the DELETE SQL statement
    int rc = sqlite3_prepare_v2(db, delete_sql, -1, &stmt, NULL);
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to prepare delete statement\n");
        return;
    }

    // Extract the 'id' from fuzz data
    int id;
    memcpy(&id, data, sizeof(id));

    // if id is negative, make it positive
    if (id < 0) {
        id = -id;
    }

    // Bind the 'id' to the DELETE statement
    sqlite3_bind_int(stmt, 1, id);

    // Print the expanded SQL statement for debugging
    //print_sqlite_stmt(stmt);

    // Execute the DELETE statement
    rc = sqlite3_step(stmt);
    if (rc != SQLITE_DONE) {
        //fprintf(stderr, "Failed to delete record from R*Tree table | Error: %d\n", rc);
    }

    // Finalize the statement to release resources
    rc = sqlite3_finalize(stmt);
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to finalize delete statement | Error: %d\n", rc);
        char *err_msg = sqlite3_errmsg(db);
        //fprintf(stderr, "Error message: %s\n", err_msg);
    }
}

// Insert a record into the R*Tree using fuzz data
void fuzz_insert_rtree_table(sqlite3 *db, const uint8_t *data, size_t size) {
    if (size < sizeof(int) + 4 * sizeof(float)) {
        // Not enough data for id, minX, maxX, minY, maxY
        return;
    }

    const char *insert_sql = "INSERT INTO rtree_idx (id, minX, maxX, minY, maxY) VALUES (?, ?, ?, ?, ?);";
    sqlite3_stmt *stmt;

    int rc = sqlite3_prepare_v2(db, insert_sql, -1, &stmt, NULL);
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to prepare insert statement\n");
        return;
    }

    // Extract fuzz data for R*Tree columns
    int id;
    float minX, maxX, minY, maxY;
    memcpy(&id, data, sizeof(id));            // ID
    memcpy(&minX, data + sizeof(id), sizeof(float));
    memcpy(&maxX, data + sizeof(id) + sizeof(float), sizeof(float));
    memcpy(&minY, data + sizeof(id) + 2 * sizeof(float), sizeof(float));
    memcpy(&maxY, data + sizeof(id) + 3 * sizeof(float), sizeof(float));

    // Bind the extracted values to the prepared statement
    sqlite3_bind_int(stmt, 1, id);
    sqlite3_bind_double(stmt, 2, minX);
    sqlite3_bind_double(stmt, 3, maxX);
    sqlite3_bind_double(stmt, 4, minY);
    sqlite3_bind_double(stmt, 5, maxY);

    //print_sqlite_stmt(stmt);

    // Execute the insert statement
    rc = sqlite3_step(stmt);
    if (rc != SQLITE_DONE) {
        //fprintf(stderr, "Failed to insert record into R*Tree table | Error: %d | Message: %s\n", rc, sqlite3_errmsg(db));
        return;
    }

    // Finalize the statement to release resources
    rc = sqlite3_finalize(stmt);
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to finalize statement | Error: %d | Message: %s\n", rc, sqlite3_errmsg(db));
        return;
    }
}

// Randomly execute a SELECT query on the R*Tree using random ranges
void fuzz_select_rtree_table(sqlite3 *db, const uint8_t *data, size_t size) {
    if (size < 4 * sizeof(float)) {
        // Not enough data for the query
        return;
    }

    // Random bounding box query with minX, maxX, minY, maxY
    float minX, maxX, minY, maxY;
    memcpy(&minX, data, sizeof(float));
    memcpy(&maxX, data + sizeof(float), sizeof(float));
    memcpy(&minY, data + 2 * sizeof(float), sizeof(float));
    memcpy(&maxY, data + 3 * sizeof(float), sizeof(float));

    // Ensure minX <= maxX and minY <= maxY
    if (minX > maxX) {
        float temp = minX;
        minX = maxX;
        maxX = temp;
    }

    if (minY > maxY) {
        float temp = minY;
        minY = maxY;
        maxY = temp;
    }

    const char *select_sql = "SELECT id, minX, maxX, minY, maxY FROM rtree_idx WHERE minX >= ? AND maxX <= ? AND minY >= ? AND maxY <= ?;";
    sqlite3_stmt *stmt;

    int rc = sqlite3_prepare_v2(db, select_sql, -1, &stmt, NULL);
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to prepare SELECT statement: %s\n", sqlite3_errmsg(db));
        return;
    }

    // Bind the values
    sqlite3_bind_double(stmt, 1, minX);
    sqlite3_bind_double(stmt, 2, maxX);
    sqlite3_bind_double(stmt, 3, minY);
    sqlite3_bind_double(stmt, 4, maxY);

    //print_sqlite_stmt(stmt);

    rc = sqlite3_step(stmt);
    if (rc != SQLITE_DONE) {
        //fprintf(stderr, "Failed to insert record into R*Tree table | Error: %d | Message: %s\n", rc, sqlite3_errmsg(db));
        return;
    }

    // Finalize the statement to release resources
    rc = sqlite3_finalize(stmt);
    if (rc != SQLITE_OK) {
        //fprintf(stderr, "Failed to finalize statement | Error: %d | Message: %s\n", rc, sqlite3_errmsg(db));
        return;
    }
}

// Randomly perform SQL operations on the R*Tree table
void fuzz_rtree_table(sqlite3 *db, const uint8_t *data, size_t size) {
    int operation = data[0] % 4;  // Random operation: 0 = Insert, 1 = Select, 2 = Delete
    const uint8_t *remaining_data = data + 1;
    size_t remaining_size = size - 1;

    switch (operation) {
        case 0:
            // Insert
            fuzz_insert_rtree_table(db, remaining_data, remaining_size);
            break;
        case 1:
            // Select
            fuzz_select_rtree_table(db, remaining_data, remaining_size);
            break;
        case 2:
            fuzz_delete_rtree_table(db, remaining_data, remaining_size);
            break;
        case 3:
            fuzz_select_rtree_circle(db, remaining_data, remaining_size);
        default:
            // No operation
            break;
    }
}

// Initialize SQLite in-memory database and create an R*Tree
static sqlite3 *initialize_db() {
    sqlite3 *db;
    if (sqlite3_open(":memory:", &db) != SQLITE_OK) {
        return NULL;
    }

    // Enable the R*Tree extension
    exec_sql(db, "PRAGMA cache_size = 10000;");
    exec_sql(db, "PRAGMA page_size = 4096;");
    exec_sql(db, "CREATE VIRTUAL TABLE IF NOT EXISTS rtree_idx USING rtree(id, minX, maxX, minY, maxY);");
    register_circle_function(db);
    return db;
}

// LLVMFuzzerTestOneInput is the main entry point for fuzzing
int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    // Initialize the database and create the R*Tree if needed
    sqlite3* db = initialize_db();
    if (!db) {
       //fprintf(stderr, "Failed to initialize SQLite database\n");
       exit(1);
    }

    // Randomly perform SQL operations on the R*Tree table
    fuzz_rtree_table(db, data, size);

    // Cleanup and close the SQLite database
    sqlite3_close(db);

    return 0;
}
