# Task 3 Pin Assignments for Altera DE1 Board
# Project: task3_top

# Clock
set_location_assignment PIN_D12 -to CLOCK_27

# Switches
set_location_assignment PIN_L22 -to SW[0]
set_location_assignment PIN_L21 -to SW[1]
set_location_assignment PIN_L20 -to SW[2]
set_location_assignment PIN_L19 -to SW[3]
set_location_assignment PIN_L18 -to SW[4]

# LEDs (LEDR)
set_location_assignment PIN_R20 -to LEDR[0]
set_location_assignment PIN_R19 -to LEDR[1]
set_location_assignment PIN_U19 -to LEDR[2]
set_location_assignment PIN_Y19 -to LEDR[3]
set_location_assignment PIN_T18 -to LEDR[4]
set_location_assignment PIN_V19 -to LEDR[5]
set_location_assignment PIN_Y18 -to LEDR[6]
set_location_assignment PIN_U18 -to LEDR[7]

# HEX0 (speed, active LOW)
set_location_assignment PIN_J2  -to HEX0[0]
set_location_assignment PIN_J1  -to HEX0[1]
set_location_assignment PIN_H2  -to HEX0[2]
set_location_assignment PIN_H1  -to HEX0[3]
set_location_assignment PIN_F2  -to HEX0[4]
set_location_assignment PIN_F1  -to HEX0[5]
set_location_assignment PIN_E2  -to HEX0[6]

# HEX1 (position, active LOW)
set_location_assignment PIN_J20 -to HEX1[0]
set_location_assignment PIN_K20 -to HEX1[1]
set_location_assignment PIN_L18 -to HEX1[2]
set_location_assignment PIN_N18 -to HEX1[3]
set_location_assignment PIN_M20 -to HEX1[4]
set_location_assignment PIN_N19 -to HEX1[5]
set_location_assignment PIN_N20 -to HEX1[6]
