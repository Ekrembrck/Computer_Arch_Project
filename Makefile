CC = gcc
CFLAGS = -Wall -O2 -g
SECURITY_FLAG = -DENABLE_SECURITY

TARGET_BIN_SEC = binary_with_security
TARGET_BIN_NO_SEC = binary_no_security
TARGET_MAT_SEC = matrix_with_security
TARGET_MAT_NO_SEC = matrix_no_security

SRCS = main.c main_matrix.c security_layer.c

all: $(TARGET_BIN_SEC) $(TARGET_BIN_NO_SEC) $(TARGET_MAT_SEC) $(TARGET_MAT_NO_SEC)

$(TARGET_BIN_SEC): main.c security_layer.c
	$(CC) $(CFLAGS) $(SECURITY_FLAG) main.c security_layer.c -o $(TARGET_BIN_SEC)

$(TARGET_BIN_NO_SEC): main.c security_layer.c
	$(CC) $(CFLAGS) main.c security_layer.c -o $(TARGET_BIN_NO_SEC)

$(TARGET_MAT_SEC): main_matrix.c security_layer.c
	$(CC) $(CFLAGS) $(SECURITY_FLAG) main_matrix.c security_layer.c -o $(TARGET_MAT_SEC)

$(TARGET_MAT_NO_SEC): main_matrix.c security_layer.c
	$(CC) $(CFLAGS) main_matrix.c security_layer.c -o $(TARGET_MAT_NO_SEC)

test: $(TARGET_BIN_SEC)
	@echo "Starting Attack Simulation"
	./$(TARGET_BIN_SEC)

clean:
	rm -f $(TARGET_BIN_SEC) $(TARGET_BIN_NO_SEC) $(TARGET_MAT_SEC) $(TARGET_MAT_NO_SEC)
