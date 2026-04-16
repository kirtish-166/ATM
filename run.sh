#!/bin/bash

# Configuration
PROJECT_ROOT="/Users/raunitkumarsharaff/Oops project/Projects/ATM"
SQLITE_JAR="$HOME/.m2/repository/org/xerial/sqlite-jdbc/3.45.3.0/sqlite-jdbc-3.45.3.0.jar"
SLF4J_JAR="$HOME/.m2/repository/org/slf4j/slf4j-api/1.7.36/slf4j-api-1.7.36.jar"
BIN_DIR="$PROJECT_ROOT/target/classes"
SRC_DIR="$PROJECT_ROOT/src/main/java"

echo "=== SecureATM Build System ==="

# 1. Create build directory
mkdir -p "$BIN_DIR"

# 2. Find all source files
echo "Detecting source files..."
# Wrap each path in double quotes for javac @sources.txt
find "$SRC_DIR" -name "*.java" | sed 's/^/"/;s/$/"/' > "$PROJECT_ROOT/sources.txt"

# 3. Compiling
echo "Compiling project..."
javac -d "$BIN_DIR" -cp "$SQLITE_JAR:$SLF4J_JAR" @"$PROJECT_ROOT/sources.txt"

if [ $? -eq 0 ]; then
    echo "Build successful!"
    echo "Launching application..."
    # 4. Running
    java -cp "$BIN_DIR:$SQLITE_JAR:$SLF4J_JAR" com.atm.Main
    rm "$PROJECT_ROOT/sources.txt"
else
    echo "Build failed. Please check errors above."
    rm "$PROJECT_ROOT/sources.txt"
    exit 1
fi
