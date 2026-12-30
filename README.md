# ACX720 FPGA Labs

This repository contains Verilog labs for the ACX720 V3 FPGA board. The labs follow the chapter order of the lab manual and use Vivado 2018.3 for simulation and on-board debugging.

## Code attribution

Most of the Verilog code in this repository comes from the [ACX720 V3 tutorial and accompanying examples](https://fpga.cn/doc/acx720-v3) by the 小梅哥 FPGA team (武汉芯路恒科技有限公司). I keep these projects as a record of my own lab work. I did not write the original examples.

This repository grants no additional license to the tutorial code.

## Hardware

| Component | Vivado 2018.3 part name |
| --- | --- |
| FPGA (Xilinx Artix-7) | `xc7a200tfbg484-2` |
| Configuration flash (Macronix, 128 Mbit) | `mx25l12845g-spi-x1_x2_x4` |

## VS Code

- [Verilog-HDL/SystemVerilog](https://marketplace.visualstudio.com/items?itemName=mshr-h.veriloghdl) uses Vivado’s `xvlog` to check Verilog syntax.
- [SystemVerilog and Verilog Formatter](https://marketplace.visualstudio.com/items?itemName=bmpenuelas.systemverilog-formatter-vscode) runs Verible to format code. For consistent formatting, enable format on save and configure Verible to use four-space indentation and a 120-column limit.

## References

- Lab manual — 《小梅哥 Xilinx ACX720 V3 FPGA 开发板自学教程》
- Board forum — [ACX720开发板 - 芯路恒电子技术论坛](https://fpga.cn/forum.php?mod=forumdisplay&fid=131)
