# RISC-V Custom Instruction Optimization for Neural Networks

## Project Overview

This project implements and optimizes common operations in Convolutional Neural Networks (CNNs) using custom RISC-V instructions. The focus is on optimizing frequently used operations such as convolution, pooling, and matrix multiplication through custom instruction design and implementation in the RISC-V architecture.

## Project Objectives

- **Implement operations using RV32IM architecture** without custom instructions
- **Add custom instructions to the cross-compiler** and implement instruction logic in the simulator source code
- **Implement operations using custom instructions** and successfully compile and execute programs
- **Compare performance** between standard RV32IM and custom instruction implementations

## CNN Operations

The project focuses on three key and frequently repeated operations in Convolutional Neural Networks:

1. **Convolution**: Core operation that extracts local features by applying small filters to input data, involving matrix multiplication and addition in small input regions.

2. **Pooling**: Used for data dimension reduction and increasing resistance to displacement. The most common type is max pooling, which selects the maximum value from a region.

3. **Matrix Multiplication**: Fundamental operation in neural networks for combining data and weights, commonly used in final network layers.

## Custom Instructions

The project implements the following custom RISC-V instructions (all R-type):

| Operation | Instruction | Description |
|-----------|-------------|-------------|
| Matrix Multiplication | `mac` | `rd = rd + (rs1 * rs2)` |
| 2x2 Convolution | `conv2x2` | Convolution with stride=1 |
| 2x2 Max Pooling | `max2x2` | Max pooling with col-stride=2 |

### MAC Instruction Details

The `mac` instruction performs multiply-accumulate operation:
- **Syntax**: `mac rd, rs1, rs2`
- **Operation**: `rd = rd + (rs1 * rs2)`
- **Type**: R-type instruction

## Implementation

### Part 1: RV32IM Implementation

The project includes a pure RISC-V assembly implementation (`moc_matrix.s`) that performs matrix multiplication using standard RV32IM instructions. This serves as a baseline for comparison with the custom instruction implementation.

**Key Features:**
- Matrix dimension validation
- Element-wise multiplication and accumulation
- Result storage in memory
- Proper indexing and address calculation

### Part 2: Custom Instruction Implementation

The project demonstrates the use of custom instructions through inline assembly in C (`matrix_with_inline_mac.c`).

**Implementation Details:**
- Uses the custom `mac` instruction for matrix multiplication
- Integrates with C code for matrix input/output
- Demonstrates seamless integration of custom instructions

## Project Structure

```
this_project/
├── matrix_with_inline_mac.c    # C implementation with custom MAC instruction
├── moc_matrix.s                # Pure RISC-V assembly implementation
├── Micro_Project_1.pdf         # Project specification document
├── report_P1.pdf              # Project report
└── README.md                  # This file
```

## Technical Requirements

### Development Environment
- **Simulator**: CPUlator or RARS for RISC-V simulation
- **Architecture**: RV32IM (RISC-V 32-bit with integer multiplication)
- **Cross-compiler**: RISC-V GNU toolchain with custom instruction support

### System Requirements
- Linux environment or WSL (Windows Subsystem for Linux)
- Sufficient RAM and CPU resources for cross-compiler build
- Approximately 7GB storage for toolchain download

## Usage

### Running the Assembly Implementation

1. Load `moc_matrix.s` in your RISC-V simulator
2. Execute the program
3. The program will perform matrix multiplication on predefined matrices

### Running the C Implementation

1. Compile with a RISC-V cross-compiler that supports custom instructions
2. Execute the binary
3. Input matrix dimensions and elements when prompted
4. The program will use the custom `mac` instruction for calculations

## Performance Analysis

The project enables comparison between:
- **Standard RV32IM**: Pure assembly implementation using basic arithmetic instructions
- **Custom Instructions**: Optimized implementation using specialized MAC operations

This comparison demonstrates the performance benefits of custom instruction design for specific computational workloads like neural network operations.

## Future Enhancements

Potential areas for expansion:
- Implementation of `conv2x2` and `max2x2` custom instructions
- Integration with more complex neural network architectures
- Performance benchmarking and optimization analysis
- Extension to support different data types and precision levels

## Academic Context

This project is part of the Microprocessor and Assembly Language course (Semester 6, Computer Engineering), demonstrating practical application of computer architecture concepts and custom instruction set design.

## License

This project is created for educational purposes as part of academic coursework.