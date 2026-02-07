# Variables
CLI = arduino-cli
BOARD = esp32:esp32:esp32c6
# Updated with your corrections: ed and zigbee
OPTIONS = ZigbeeMode=ed,PartitionScheme=zigbee,CDCOnBoot=cdc
FQBN = $(BOARD):$(OPTIONS)

# Auto-detect the serial port on Raspberry Pi
PORT = $(shell ls /dev/ttyUSB* /dev/ttyACM* 2>/dev/null | head -n 1)

all: compile

compile:
	@echo "Compiling for $(BOARD)..."
	$(CLI) compile --fqbn $(FQBN) .

install: compile
	@if [ -z "$(PORT)" ]; then \
		echo "Error: No ESP32-C6 detected."; exit 1; \
	fi
	@echo "Found board at $(PORT). Uploading..."
	$(CLI) upload -p $(PORT) --fqbn $(FQBN) .

# View Zigbee logs over the serial port
monitor:
	@if [ -z "$(PORT)" ]; then \
		echo "Error: No board found to monitor."; exit 1; \
	fi
	$(CLI) monitor -p $(PORT) --config baudrate=115200

# Flash the board and immediately open the serial monitor
run: install monitor

# Emergency recovery (slow, wipes everything)
reset-flash: compile
	$(CLI) upload -p $(PORT) --fqbn $(FQBN) --property "erase_all=true" .

clean:
	rm -rf build/

.PHONY: all compile install monitor clean

