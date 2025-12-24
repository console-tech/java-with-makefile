# Diretórios
SRC_MAIN := src/main/java
SRC_TEST := src/test/java
LIB_DIR := libs

OUT_MAIN := target/classes
OUT_TEST := target/test-classes

JAR_FILE := target/app.jar
MANIFEST := target/manifest.txt

MAIN_CLASS := br.com.consoletech.Main
TEST_CLASS := br.com.consoletech.MainTest

# Sources
MAIN_SOURCES := $(shell find $(SRC_MAIN) -name "*.java")
TEST_SOURCES := $(shell find $(SRC_TEST) -name "*.java")

# JARs externos (tudo que estiver em lib)
LIB_JARS := $(wildcard $(LIB_DIR)/*.jar)
CLASSPATH := $(OUT_MAIN)$(if $(LIB_JARS),:$(subst $(space),:,$(LIB_JARS)))

# Default
all: jar

# Compile main
compile:
	mkdir -p $(OUT_MAIN)
	javac -d $(OUT_MAIN) $(if $(LIB_JARS),-cp $(subst $(space),:,$(LIB_JARS))) $(MAIN_SOURCES)

# Compile tests
compile-test: compile
	mkdir -p $(OUT_TEST)
	javac -cp $(CLASSPATH):$(OUT_TEST) -d $(OUT_TEST) $(TEST_SOURCES)

# Manifest
manifest:
	mkdir -p target
	echo "Main-Class: $(MAIN_CLASS)" > $(MANIFEST)
	echo "" >> $(MANIFEST)

# Jar (inclui libs)
jar: compile manifest
	jar cfm $(JAR_FILE) $(MANIFEST) -C $(OUT_MAIN) .
	@echo "Libraries (libs/*.jar) não embutidas no JAR principal, use -cp para rodar se precisar."

# Run app
run: compile
	java -cp $(CLASSPATH) $(MAIN_CLASS)

# Run tests
test: compile-test
	java -cp $(CLASSPATH):$(OUT_TEST) $(TEST_CLASS)

# Clean
clean:
	rm -rf target

.PHONY: all compile compile-test manifest jar run test clean