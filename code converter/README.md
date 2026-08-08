# 4-Bit Binary to Gray and Gray to Binary Code Converter

## Overview

This project implements a 4-bit Code Converter using Verilog HDL.

The circuit performs two types of conversion:

1. Binary to Gray Code
2. Gray Code to Binary

A mode input is used to select the required conversion.

## Features

- 4-bit Binary input
- 4-bit Gray input
- Binary-to-Gray conversion
- Gray-to-Binary conversion
- Verilog HDL implementation
- Verilog testbench
- Simulation waveform support
- Easy to simulate using Icarus Verilog

## Block Diagram

```text
                    +----------------------+
 Binary Input ----->|                      |
                    |                      |
 Gray Input ------->|   CODE CONVERTER     |-----> Result
                    |                      |
 Mode ------------->|                      |
                    +----------------------+

 Mode = 0 : Binary to Gray
 Mode = 1 : Gray to Binary