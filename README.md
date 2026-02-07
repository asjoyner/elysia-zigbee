# Arduino-ESP32 Zigbee Color Dimmable Board for Modern Forms Elysia Sconce

The Modern Forms Elysia wall sconce is beautiful, but it not color temperature controlable and produces a flickering effect when driven with noisy a A/C input voltage.  Thus, this project was started to create a board which will rectify both of those shortcomings.

If that sounds useful to you, it would be a modest effort to adopt the code and designs in this project and adapt them to improve other light fixtures.  Future work here will likely target the Modern Forms Vigo sconce, as an example others could follow.

## Hardware Required

### Bill of Materials

This is designed around the following bill-of-materials:

| Hardware | Quantity | Cost (USD, 2026) |
| ESP32-C6 | 1 | $3 |

### Manufacturing the board

TODO

### Swapping the old board for the new board

TODO

## Configure the Software

TODO

### Setting up Arduino IDE

To build this, the simplest approach is to use the arduino-cli project.  These directions assume you have familiarity with linux, and can interpret vague guidance like this:

```
mkdir -p ~/code/
cd ~/code/
git clone https://github.com/arduino/arduino-cli.git
go build .
ln -s ~/code/arduino-cli/arduino-cli ~/bin/
cd -  # return to this directory
arduino-cli core update-index
arduino-cli core install esp32:esp32
make install
```

### Building and Installing the Firmware

   * Connect the USB port on the board to your computer.
   * Run `make install`.

## Troubleshooting

Consult the Makefile for additional debugging option.
