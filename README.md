# FPGA-Based-Multilayer-Perceptron-MLP-Hand-Movement-Classification-case-
This repository contains the VHDL implementation of a Multilayer Perceptron (MLP) neural network designed to classify 10 different hand movements using an FPGA. The design was developed for the Digilent Basys 3 FPGA development board and implemented using Xilinx Vivado. 

The neural network is described in VHDL, while its trained parameters (weights and biases) and test input samples are stored in memory initialization files (.coe).

The repository also includes Python scripts used to train the neural network, extract the trained parameters, and convert them into COE files compatible with Xilinx memory IP cores.

2. Repository Contents

The project files are organized into the following categories:

2.1. VHDL Source Files (.vhd)

The .vhd files contain the hardware description of the neural network and its supporting modules.

These files implement the MLP architecture, including:

Neural network control and finite state machines.

Clock generation and timing control.

Input data and weight memory selection.

Registers and register banks.

Arithmetic operations, including multiplication and accumulation.

Activation function implementation (ReLU).

Maximum-value identification for selecting the predicted class.

Input debouncing and control logic.

The top-level module is mlp.vhd, which integrates the different components of the neural network.

The MLP module can also be instantiated as a component within a higher-level VHDL design, allowing the neural network to be reused in other FPGA-based applications.

2.2. Memory Initialization Files (.coe)

The .coe files contain the trained neural network parameters and input test samples. These files are formatted as long binary vectors to allow initialization of the internal FPGA memories through the Xilinx Block Memory Generator IP.

The memory contents are organized as follows:

Memory

Data width

Number of words

Description

Weights

1600 bits

210

Stores the neural network weights

Biases

32 bits

210

Stores the neural network biases

Input samples

1072 bits

100

Stores 100 test input vectors

Weights memory: Each memory word contains 1600 bits and stores the weights associated with a neural network operation. The memory contains 210 words.

Biases memory: Each word contains a 32-bit bias value, with 210 words in total.

Input memory: Each word contains 1072 bits, corresponding to 67 input features, each represented using 16 bits:

[
67 \times 16 = 1072 \text{ bits}
]

The memory contains 100 input samples, allowing the user to select and evaluate different test vectors.

Why are COE files used?

The COE format is required by the Xilinx Block Memory Generator IP to initialize the FPGA's internal memory resources.

The binary values are arranged in the format expected by Vivado so that the memory contents can be loaded and stored in the FPGA's internal memory, configured as ROM for this application.

Important: The COE files must be associated with their corresponding Block Memory Generator IP instances. Make sure that the data width, memory depth, and initialization file are consistent with the memory configuration.

2.3. Xilinx IP Configuration Files (.xci)

The .xci files correspond to the Xilinx IP cores generated in Vivado, mainly the Block Memory Generator instances used to implement the internal memories.

These files preserve the IP configuration, including parameters such as memory width and depth.

However, when opening the project on another computer or in a different directory, Vivado may report errors while loading some IP cores. This can happen because the stored file references or paths to the original COE initialization files are no longer valid.

Recommended procedure:

Open the project in Vivado.

Check the Block Memory Generator IP instances.

Open the configuration of each corresponding memory IP.

Assign the appropriate COE file to each IP instance.

Verify that the memory width and depth match the specifications described above.

Regenerate the IP output products if necessary.

Run synthesis and implementation again.

In most cases, it is not necessary to recreate the entire neural network design. The main requirement is to correctly associate the COE files with their corresponding memory IP cores.

2.4. Constraints File (.xdc)

The repository includes the Basys 3 constraints file (.xdc), which defines the physical FPGA pin assignments and timing constraints required by the development board.

This file maps the design signals to the corresponding physical resources, including:

Clock input.

Push buttons.

Slide switches.

LEDs.

The constraints file is intended for the Digilent Basys 3 board. If another FPGA board is used, the pin assignments and timing constraints must be adapted accordingly.

2.5. Python Scripts (.py)

The Python files contain the software implementation and parameter-generation utilities used during the development of the neural network.

Their main purposes are:

Training the MLP neural network in software.

Extracting the trained weights and biases.

Organizing the parameters according to the hardware architecture.

Converting the extracted parameters into binary vectors.

Generating COE files for initialization of the FPGA internal memories.

Preparing the input test samples for hardware evaluation.

These scripts establish the connection between the software-trained neural network and its hardware implementation in VHDL.

3. Hardware Operation

The design can be tested directly on the Digilent Basys 3 development board.

The board uses its push buttons and slide switches to control the neural network and select the input test samples.

3.1. Control Buttons

The following buttons are used:

Basys 3 control

Function

Upper push button (BTNU)

Reset the system

Center push button (BTNC)

Start the classification process

3.2. Input Selection Using Slide Switches

The slide switches are used to select one of the 100 input samples stored in the input ROM.

A 7-bit binary address is used to select the memory location.

Switches in the upper position represent logic 1.

Switches in the lower position represent logic 0.

The seven switches are interpreted as a binary address.

The rightmost switch corresponds to the least significant bit (LSB), and the leftmost switch corresponds to the most significant bit (MSB).

The selected address must correspond to a valid memory location (0–99).

For example, the binary address is formed by reading the seven switches from left to right, with the rightmost switch representing bit 0.

3.3. Classification Procedure

Follow these steps to execute a classification:

Reset the system: Press the upper push button (BTNU) on the Basys 3 board.

Select an input sample: Use the seven slide switches to set the binary address of the desired input vector.

Start classification: Press the center push button (BTNC).

Wait for processing: The MLP executes the classification process using the selected input vector and the weights and biases stored in the internal memories.

Observe the result: The LEDs indicate the activated output neuron corresponding to the predicted class.

The neural network has 10 output neurons, each associated with one of the 10 classified hand movements. Therefore, the activated output indicates the predicted movement class.

4. Reusing the MLP Module

The mlp entity is the top-level module of the neural network implementation.

It can be instantiated in a higher-level VHDL design as a hardware component for other applications that require neural network-based classification.

To reuse the module:

Include the required VHDL source files in the new Vivado project.

Include the corresponding Xilinx IP cores.

Associate the COE initialization files with their respective memory IP instances.

Verify the input, output, clock, and reset connections.

Adapt the external control logic and physical constraints to the target application.

The internal neural network architecture and its memory organization must remain consistent with the trained parameters.

5. Requirements

Digilent Basys 3 FPGA development board.

Xilinx Vivado Design Suite.

Xilinx Block Memory Generator IP.

VHDL source files (.vhd).

Memory initialization files (.coe).

IP configuration files (.xci).

Python environment for training and parameter-generation scripts.

6. Important Notes

The design was developed specifically for the Digilent Basys 3 board.

The .xdc file contains the physical pin assignments for this board.

The .coe files are essential for initializing the weights, biases, and input sample memories.

If Vivado reports missing COE files or IP configuration errors, check the initialization file paths and reassign the corresponding COE files in the Block Memory Generator configuration.

The input ROM contains 100 test samples. Only addresses from 0 to 99 should be selected.

The neural network has 10 output classes, corresponding to 10 hand movements.

The Python implementation is provided to document the software training process and the conversion of the trained parameters into a format suitable for FPGA implementation.

The hardware implementation uses the trained parameters stored in the internal FPGA memories; the Python scripts are not required during FPGA operation.

7. Project Workflow

The overall development workflow is summarized below:

        Python MLP Training
                |
                v
      Weight and Bias Extraction
                |
                v
       Binary Vector Conversion
                |
                v
          COE File Generation
                |
                v
       Xilinx Block Memory Generator
                |
                v
          FPGA Internal ROMs
                |
                v
          VHDL MLP Hardware
                |
                v
       Hand Movement Classification
                |
                v
           Basys 3 LEDs

8. Acknowledgments

This project demonstrates the hardware implementation of a trained Multilayer Perceptron neural network using VHDL and Xilinx FPGA resources.

The software training, parameter extraction, memory initialization, and hardware implementation are integrated into a single workflow to enable standalone neural network inference on the FPGA.
