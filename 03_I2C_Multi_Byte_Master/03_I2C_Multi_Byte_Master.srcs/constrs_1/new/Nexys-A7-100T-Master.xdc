# Clock signal
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports clock_100]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} -add [get_ports clock_100]


## LEDs

set_property -dict {PACKAGE_PIN H17 IOSTANDARD LVCMOS33} [get_ports LED_0]
set_property -dict {PACKAGE_PIN K15 IOSTANDARD LVCMOS33} [get_ports LED_1]
set_property -dict {PACKAGE_PIN J13 IOSTANDARD LVCMOS33} [get_ports LED_2]
set_property -dict { PACKAGE_PIN N14   IOSTANDARD LVCMOS33 } [get_ports LED_3]; #IO_L8P_T1_D11_14 Sch=led[3]
set_property -dict { PACKAGE_PIN R18   IOSTANDARD LVCMOS33 } [get_ports LED_4]; #IO_L7P_T1_D09_14 Sch=led[4]

##Buttons

set_property -dict {PACKAGE_PIN C12 IOSTANDARD LVCMOS33} [get_ports reset]
set_property -dict {PACKAGE_PIN N17 IOSTANDARD LVCMOS33} [get_ports BTNC]
set_property -dict { PACKAGE_PIN M18   IOSTANDARD LVCMOS33 } [get_ports BTNU]; #IO_L4N_T0_D05_14 Sch=btnu
set_property -dict {PACKAGE_PIN P17 IOSTANDARD LVCMOS33} [get_ports BTNL]
set_property -dict { PACKAGE_PIN M17   IOSTANDARD LVCMOS33 } [get_ports BTNR]; #IO_L10N_T1_D15_14 Sch=btnr
set_property -dict { PACKAGE_PIN P18   IOSTANDARD LVCMOS33 } [get_ports BTND]; #IO_L9N_T1_DQS_D13_14 Sch=btnd

## BCP SPECIFIC

set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS33} [get_ports SCL]
set_property PULLTYPE PULLUP [get_ports SCL]
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS33} [get_ports SDA]
set_property PULLTYPE PULLUP [get_ports SDA]

#7 segment display

#set_property -dict { PACKAGE_PIN T10   IOSTANDARD LVCMOS33 } [get_ports {  seg[0] }]; #IO_L24N_T3_A00_D16_14 Sch=ca
#set_property -dict { PACKAGE_PIN R10   IOSTANDARD LVCMOS33 } [get_ports {  seg[1] }]; #IO_25_14 Sch=cb
#set_property -dict { PACKAGE_PIN K16   IOSTANDARD LVCMOS33 } [get_ports {  seg[2] }]; #IO_25_15 Sch=cc
#set_property -dict { PACKAGE_PIN K13   IOSTANDARD LVCMOS33 } [get_ports {  seg[3] }]; #IO_L17P_T2_A26_15 Sch=cd
#set_property -dict { PACKAGE_PIN P15   IOSTANDARD LVCMOS33 } [get_ports {  seg[4] }]; #IO_L13P_T2_MRCC_14 Sch=ce
#set_property -dict { PACKAGE_PIN T11   IOSTANDARD LVCMOS33 } [get_ports {  seg[5] }]; #IO_L19P_T3_A10_D26_14 Sch=cf
#set_property -dict { PACKAGE_PIN L18   IOSTANDARD LVCMOS33 } [get_ports {  seg[6] }]; #IO_L4P_T0_D04_14 Sch=cg

#set_property -dict { PACKAGE_PIN H15   IOSTANDARD LVCMOS33 } [get_ports { dp }]; #IO_L19N_T3_A21_VREF_15 Sch=dp

#set_property -dict { PACKAGE_PIN J17   IOSTANDARD LVCMOS33 } [get_ports { an[0] }]; #IO_L23P_T3_FOE_B_15 Sch=an[0]
#set_property -dict { PACKAGE_PIN J18   IOSTANDARD LVCMOS33 } [get_ports { an[1] }]; #IO_L23N_T3_FWE_B_15 Sch=an[1]
#set_property -dict { PACKAGE_PIN T9    IOSTANDARD LVCMOS33 } [get_ports { an[2] }]; #IO_L24P_T3_A01_D17_14 Sch=an[2]
#set_property -dict { PACKAGE_PIN J14   IOSTANDARD LVCMOS33 } [get_ports { an[3] }]; #IO_L19P_T3_A22_15 Sch=an[3]
#set_property -dict { PACKAGE_PIN P14   IOSTANDARD LVCMOS33 } [get_ports { an[4] }]; #IO_L8N_T1_D12_14 Sch=an[4]
#set_property -dict { PACKAGE_PIN T14   IOSTANDARD LVCMOS33 } [get_ports { an[5] }]; #IO_L14P_T2_SRCC_14 Sch=an[5]
#set_property -dict { PACKAGE_PIN K2    IOSTANDARD LVCMOS33 } [get_ports { an[6] }]; #IO_L23P_T3_35 Sch=an[6]
#set_property -dict { PACKAGE_PIN U13   IOSTANDARD LVCMOS33 } [get_ports { an[7] }]; #IO_L23N_T3_A02_D18_14 Sch=an[7]


##Buttons

#set_property -dict { PACKAGE_PIN C12   IOSTANDARD LVCMOS33 } [get_ports { CPU_RESETN }]; #IO_L3P_T0_DQS_AD1P_15 Sch=cpu_resetn

#set_property -dict { PACKAGE_PIN N17   IOSTANDARD LVCMOS33 } [get_ports { BTNC }]; #IO_L9P_T1_DQS_14 Sch=btnc
#set_property -dict { PACKAGE_PIN M18   IOSTANDARD LVCMOS33 } [get_ports { BTNU }]; #IO_L4N_T0_D05_14 Sch=btnu
#set_property -dict { PACKAGE_PIN P17   IOSTANDARD LVCMOS33 } [get_ports { BTNL }]; #IO_L12P_T1_MRCC_14 Sch=btnl
#set_property -dict { PACKAGE_PIN M17   IOSTANDARD LVCMOS33 } [get_ports { BTNR }]; #IO_L10N_T1_D15_14 Sch=btnr
#set_property -dict { PACKAGE_PIN P18   IOSTANDARD LVCMOS33 } [get_ports { BTND }]; #IO_L9N_T1_DQS_D13_14 Sch=btnd


##Pmod Headers


##Pmod Header JA

#set_property -dict { PACKAGE_PIN C17   IOSTANDARD LVCMOS33 } [get_ports { JA[1] }]; #IO_L20N_T3_A19_15 Sch=ja[1]
#set_property -dict { PACKAGE_PIN D18   IOSTANDARD LVCMOS33 } [get_ports { JA[2] }]; #IO_L21N_T3_DQS_A18_15 Sch=ja[2]
#set_property -dict { PACKAGE_PIN E18   IOSTANDARD LVCMOS33 } [get_ports { JA[3] }]; #IO_L21P_T3_DQS_15 Sch=ja[3]
#set_property -dict { PACKAGE_PIN G17   IOSTANDARD LVCMOS33 } [get_ports { JA[4] }]; #IO_L18N_T2_A23_15 Sch=ja[4]
#set_property -dict { PACKAGE_PIN D17   IOSTANDARD LVCMOS33 } [get_ports { JA[7] }]; #IO_L16N_T2_A27_15 Sch=ja[7]
#set_property -dict { PACKAGE_PIN E17   IOSTANDARD LVCMOS33 } [get_ports { JA[8] }]; #IO_L16P_T2_A28_15 Sch=ja[8]
#set_property -dict { PACKAGE_PIN F18   IOSTANDARD LVCMOS33 } [get_ports { JA[9] }]; #IO_L22N_T3_A16_15 Sch=ja[9]
#set_property -dict { PACKAGE_PIN G18   IOSTANDARD LVCMOS33 } [get_ports { JA[10] }]; #IO_L22P_T3_A17_15 Sch=ja[10]


##Pmod Header JB

#set_property -dict { PACKAGE_PIN D14   IOSTANDARD LVCMOS33 } [get_ports { JB[1] }]; #IO_L1P_T0_AD0P_15 Sch=jb[1]
#set_property -dict { PACKAGE_PIN F16   IOSTANDARD LVCMOS33 } [get_ports { JB[2] }]; #IO_L14N_T2_SRCC_15 Sch=jb[2]
#set_property -dict { PACKAGE_PIN G16   IOSTANDARD LVCMOS33 } [get_ports { JB[3] }]; #IO_L13N_T2_MRCC_15 Sch=jb[3]
#set_property -dict { PACKAGE_PIN H14   IOSTANDARD LVCMOS33 } [get_ports { JB[4] }]; #IO_L15P_T2_DQS_15 Sch=jb[4]
#set_property -dict { PACKAGE_PIN E16   IOSTANDARD LVCMOS33 } [get_ports { JB[7] }]; #IO_L11N_T1_SRCC_15 Sch=jb[7]
#set_property -dict { PACKAGE_PIN F13   IOSTANDARD LVCMOS33 } [get_ports { JB[8] }]; #IO_L5P_T0_AD9P_15 Sch=jb[8]
#set_property -dict { PACKAGE_PIN G13   IOSTANDARD LVCMOS33 } [get_ports { JB[9] }]; #IO_0_15 Sch=jb[9]
#set_property -dict { PACKAGE_PIN H16   IOSTANDARD LVCMOS33 } [get_ports { JB[10] }]; #IO_L13P_T2_MRCC_15 Sch=jb[10]


##Pmod Header JC

#set_property -dict { PACKAGE_PIN K1    IOSTANDARD LVCMOS33 } [get_ports { JC[1] }]; #IO_L23N_T3_35 Sch=jc[1]
#set_property -dict { PACKAGE_PIN F6    IOSTANDARD LVCMOS33 } [get_ports { JC[2] }]; #IO_L19N_T3_VREF_35 Sch=jc[2]
#set_property -dict { PACKAGE_PIN J2    IOSTANDARD LVCMOS33 } [get_ports { JC[3] }]; #IO_L22N_T3_35 Sch=jc[3]
#set_property -dict { PACKAGE_PIN G6    IOSTANDARD LVCMOS33 } [get_ports { JC[4] }]; #IO_L19P_T3_35 Sch=jc[4]
#set_property -dict { PACKAGE_PIN E7    IOSTANDARD LVCMOS33 } [get_ports { JC[7] }]; #IO_L6P_T0_35 Sch=jc[7]
#set_property -dict { PACKAGE_PIN J3    IOSTANDARD LVCMOS33 } [get_ports { JC[8] }]; #IO_L22P_T3_35 Sch=jc[8]
#set_property -dict { PACKAGE_PIN J4    IOSTANDARD LVCMOS33 } [get_ports { JC[9] }]; #IO_L21P_T3_DQS_35 Sch=jc[9]
#set_property -dict { PACKAGE_PIN E6    IOSTANDARD LVCMOS33 } [get_ports { JC[10] }]; #IO_L5P_T0_AD13P_35 Sch=jc[10]


##Pmod Header JD

#set_property -dict { PACKAGE_PIN H4    IOSTANDARD LVCMOS33 } [get_ports { JD[1] }]; #IO_L21N_T3_DQS_35 Sch=jd[1]
#set_property -dict { PACKAGE_PIN H1    IOSTANDARD LVCMOS33 } [get_ports { JD[2] }]; #IO_L17P_T2_35 Sch=jd[2]
#set_property -dict { PACKAGE_PIN G1    IOSTANDARD LVCMOS33 } [get_ports { JD[3] }]; #IO_L17N_T2_35 Sch=jd[3]
#set_property -dict { PACKAGE_PIN G3    IOSTANDARD LVCMOS33 } [get_ports { JD[4] }]; #IO_L20N_T3_35 Sch=jd[4]
#set_property -dict { PACKAGE_PIN H2    IOSTANDARD LVCMOS33 } [get_ports { JD[7] }]; #IO_L15P_T2_DQS_35 Sch=jd[7]
#set_property -dict { PACKAGE_PIN G4    IOSTANDARD LVCMOS33 } [get_ports { JD[8] }]; #IO_L20P_T3_35 Sch=jd[8]
#set_property -dict { PACKAGE_PIN G2    IOSTANDARD LVCMOS33 } [get_ports { JD[9] }]; #IO_L15N_T2_DQS_35 Sch=jd[9]
#set_property -dict { PACKAGE_PIN F3    IOSTANDARD LVCMOS33 } [get_ports { JD[10] }]; #IO_L13N_T2_MRCC_35 Sch=jd[10]


#Pmod Header JXADC

set_property -dict { PACKAGE_PIN A14   IOSTANDARD LVCMOS33     } [get_ports { vauxn3 }]; #IO_L9N_T1_DQS_AD3N_15 Sch=xa_n[1]
set_property -dict { PACKAGE_PIN A13   IOSTANDARD LVCMOS33     } [get_ports { vauxp3 }]; #IO_L9P_T1_DQS_AD3P_15 Sch=xa_p[1]
set_property -dict { PACKAGE_PIN A16   IOSTANDARD LVCMOS33     } [get_ports { vauxn10}]; #IO_L8N_T1_AD10N_15 Sch=xa_n[2]
set_property -dict { PACKAGE_PIN A15   IOSTANDARD LVCMOS33     } [get_ports { vauxp10 }]; #IO_L8P_T1_AD10P_15 Sch=xa_p[2]
set_property -dict { PACKAGE_PIN B17   IOSTANDARD LVCMOS33     } [get_ports { vauxn2 }]; #IO_L7N_T1_AD2N_15 Sch=xa_n[3]
set_property -dict { PACKAGE_PIN B16   IOSTANDARD LVCMOS33     } [get_ports { vauxp2 }]; #IO_L7P_T1_AD2P_15 Sch=xa_p[3]
set_property -dict { PACKAGE_PIN A18   IOSTANDARD LVCMOS33     } [get_ports { vauxn11 }]; #IO_L10N_T1_AD11N_15 Sch=xa_n[4]
set_property -dict { PACKAGE_PIN B18   IOSTANDARD LVCMOS33     } [get_ports { vauxp11 }]; #IO_L10P_T1_AD11P_15 Sch=xa_p[4]


##VGA Connector

#set_property -dict { PACKAGE_PIN A3    IOSTANDARD LVCMOS33 } [get_ports { VGA_R[0] }]; #IO_L8N_T1_AD14N_35 Sch=vga_r[0]
#set_property -dict { PACKAGE_PIN B4    IOSTANDARD LVCMOS33 } [get_ports { VGA_R[1] }]; #IO_L7N_T1_AD6N_35 Sch=vga_r[1]
#set_property -dict { PACKAGE_PIN C5    IOSTANDARD LVCMOS33 } [get_ports { VGA_R[2] }]; #IO_L1N_T0_AD4N_35 Sch=vga_r[2]
#set_property -dict { PACKAGE_PIN A4    IOSTANDARD LVCMOS33 } [get_ports { VGA_R[3] }]; #IO_L8P_T1_AD14P_35 Sch=vga_r[3]

#set_property -dict { PACKAGE_PIN C6    IOSTANDARD LVCMOS33 } [get_ports { VGA_G[0] }]; #IO_L1P_T0_AD4P_35 Sch=vga_g[0]
#set_property -dict { PACKAGE_PIN A5    IOSTANDARD LVCMOS33 } [get_ports { VGA_G[1] }]; #IO_L3N_T0_DQS_AD5N_35 Sch=vga_g[1]
#set_property -dict { PACKAGE_PIN B6    IOSTANDARD LVCMOS33 } [get_ports { VGA_G[2] }]; #IO_L2N_T0_AD12N_35 Sch=vga_g[2]
#set_property -dict { PACKAGE_PIN A6    IOSTANDARD LVCMOS33 } [get_ports { VGA_G[3] }]; #IO_L3P_T0_DQS_AD5P_35 Sch=vga_g[3]

#set_property -dict { PACKAGE_PIN B7    IOSTANDARD LVCMOS33 } [get_ports { VGA_B[0] }]; #IO_L2P_T0_AD12P_35 Sch=vga_b[0]
#set_property -dict { PACKAGE_PIN C7    IOSTANDARD LVCMOS33 } [get_ports { VGA_B[1] }]; #IO_L4N_T0_35 Sch=vga_b[1]
#set_property -dict { PACKAGE_PIN D7    IOSTANDARD LVCMOS33 } [get_ports { VGA_B[2] }]; #IO_L6N_T0_VREF_35 Sch=vga_b[2]
#set_property -dict { PACKAGE_PIN D8    IOSTANDARD LVCMOS33 } [get_ports { VGA_B[3] }]; #IO_L4P_T0_35 Sch=vga_b[3]

#set_property -dict { PACKAGE_PIN B11   IOSTANDARD LVCMOS33 } [get_ports { VGA_HS }]; #IO_L4P_T0_15 Sch=vga_hs
#set_property -dict { PACKAGE_PIN B12   IOSTANDARD LVCMOS33 } [get_ports { VGA_VS }]; #IO_L3N_T0_DQS_AD1N_15 Sch=vga_vs


##Micro SD Connector

#set_property -dict { PACKAGE_PIN E2    IOSTANDARD LVCMOS33 } [get_ports { SD_RESET }]; #IO_L14P_T2_SRCC_35 Sch=sd_reset
#set_property -dict { PACKAGE_PIN A1    IOSTANDARD LVCMOS33 } [get_ports { SD_CD }]; #IO_L9N_T1_DQS_AD7N_35 Sch=sd_cd
#set_property -dict { PACKAGE_PIN B1    IOSTANDARD LVCMOS33 } [get_ports { SD_SCK }]; #IO_L9P_T1_DQS_AD7P_35 Sch=sd_sck
#set_property -dict { PACKAGE_PIN C1    IOSTANDARD LVCMOS33 } [get_ports { SD_CMD }]; #IO_L16N_T2_35 Sch=sd_cmd
#set_property -dict { PACKAGE_PIN C2    IOSTANDARD LVCMOS33 } [get_ports { SD_DAT[0] }]; #IO_L16P_T2_35 Sch=sd_dat[0]
#set_property -dict { PACKAGE_PIN E1    IOSTANDARD LVCMOS33 } [get_ports { SD_DAT[1] }]; #IO_L18N_T2_35 Sch=sd_dat[1]
#set_property -dict { PACKAGE_PIN F1    IOSTANDARD LVCMOS33 } [get_ports { SD_DAT[2] }]; #IO_L18P_T2_35 Sch=sd_dat[2]
#set_property -dict { PACKAGE_PIN D2    IOSTANDARD LVCMOS33 } [get_ports { SD_DAT[3] }]; #IO_L14N_T2_SRCC_35 Sch=sd_dat[3]


##Accelerometer

#set_property -dict { PACKAGE_PIN E15   IOSTANDARD LVCMOS33 } [get_ports { ACL_MISO }]; #IO_L11P_T1_SRCC_15 Sch=acl_miso
#set_property -dict { PACKAGE_PIN F14   IOSTANDARD LVCMOS33 } [get_ports { ACL_MOSI }]; #IO_L5N_T0_AD9N_15 Sch=acl_mosi
#set_property -dict { PACKAGE_PIN F15   IOSTANDARD LVCMOS33 } [get_ports { ACL_SCLK }]; #IO_L14P_T2_SRCC_15 Sch=acl_sclk
#set_property -dict { PACKAGE_PIN D15   IOSTANDARD LVCMOS33 } [get_ports { ACL_CSN }]; #IO_L12P_T1_MRCC_15 Sch=acl_csn
#set_property -dict { PACKAGE_PIN B13   IOSTANDARD LVCMOS33 } [get_ports { ACL_INT[1] }]; #IO_L2P_T0_AD8P_15 Sch=acl_int[1]
#set_property -dict { PACKAGE_PIN C16   IOSTANDARD LVCMOS33 } [get_ports { ACL_INT[2] }]; #IO_L20P_T3_A20_15 Sch=acl_int[2]


##Temperature Sensor

#set_property -dict { PACKAGE_PIN C14   IOSTANDARD LVCMOS33 } [get_ports { TMP_SCL }]; #IO_L1N_T0_AD0N_15 Sch=tmp_scl
#set_property -dict { PACKAGE_PIN C15   IOSTANDARD LVCMOS33 } [get_ports { TMP_SDA }]; #IO_L12N_T1_MRCC_15 Sch=tmp_sda
#set_property -dict { PACKAGE_PIN D13   IOSTANDARD LVCMOS33 } [get_ports { TMP_INT }]; #IO_L6N_T0_VREF_15 Sch=tmp_int
#set_property -dict { PACKAGE_PIN B14   IOSTANDARD LVCMOS33 } [get_ports { TMP_CT }]; #IO_L2N_T0_AD8N_15 Sch=tmp_ct

##Omnidirectional Microphone

#set_property -dict { PACKAGE_PIN J5    IOSTANDARD LVCMOS33 } [get_ports { M_CLK }]; #IO_25_35 Sch=m_clk
#set_property -dict { PACKAGE_PIN H5    IOSTANDARD LVCMOS33 } [get_ports { M_DATA }]; #IO_L24N_T3_35 Sch=m_data
#set_property -dict { PACKAGE_PIN F5    IOSTANDARD LVCMOS33 } [get_ports { M_LRSEL }]; #IO_0_35 Sch=m_lrsel


##PWM Audio Amplifier

#set_property -dict { PACKAGE_PIN A11   IOSTANDARD LVCMOS33 } [get_ports { AUD_PWM }]; #IO_L4N_T0_15 Sch=aud_pwm
#set_property -dict { PACKAGE_PIN D12   IOSTANDARD LVCMOS33 } [get_ports { AUD_SD }]; #IO_L6P_T0_15 Sch=aud_sd


##USB-RS232 Interface

#set_property -dict { PACKAGE_PIN C4    IOSTANDARD LVCMOS33 } [get_ports { UART_TXD_IN }]; #IO_L7P_T1_AD6P_35 Sch=uart_txd_in
#set_property -dict { PACKAGE_PIN D4    IOSTANDARD LVCMOS33 } [get_ports { UART_RXD_OUT }]; #IO_L11N_T1_SRCC_35 Sch=uart_rxd_out
#set_property -dict { PACKAGE_PIN D3    IOSTANDARD LVCMOS33 } [get_ports { UART_CTS }]; #IO_L12N_T1_MRCC_35 Sch=uart_cts
#set_property -dict { PACKAGE_PIN E5    IOSTANDARD LVCMOS33 } [get_ports { UART_RTS }]; #IO_L5N_T0_AD13N_35 Sch=uart_rts

##USB HID (PS/2)

#set_property -dict { PACKAGE_PIN F4    IOSTANDARD LVCMOS33 } [get_ports { PS2_CLK }]; #IO_L13P_T2_MRCC_35 Sch=ps2_clk
#set_property -dict { PACKAGE_PIN B2    IOSTANDARD LVCMOS33 } [get_ports { PS2_DATA }]; #IO_L10N_T1_AD15N_35 Sch=ps2_data


##SMSC Ethernet PHY

#set_property -dict { PACKAGE_PIN C9    IOSTANDARD LVCMOS33 } [get_ports { ETH_MDC }]; #IO_L11P_T1_SRCC_16 Sch=eth_mdc
#set_property -dict { PACKAGE_PIN A9    IOSTANDARD LVCMOS33 } [get_ports { ETH_MDIO }]; #IO_L14N_T2_SRCC_16 Sch=eth_mdio
#set_property -dict { PACKAGE_PIN B3    IOSTANDARD LVCMOS33 } [get_ports { ETH_RSTN }]; #IO_L10P_T1_AD15P_35 Sch=eth_rstn
#set_property -dict { PACKAGE_PIN D9    IOSTANDARD LVCMOS33 } [get_ports { ETH_CRSDV }]; #IO_L6N_T0_VREF_16 Sch=eth_crsdv
#set_property -dict { PACKAGE_PIN C10   IOSTANDARD LVCMOS33 } [get_ports { ETH_RXERR }]; #IO_L13N_T2_MRCC_16 Sch=eth_rxerr
#set_property -dict { PACKAGE_PIN C11   IOSTANDARD LVCMOS33 } [get_ports { ETH_RXD[0] }]; #IO_L13P_T2_MRCC_16 Sch=eth_rxd[0]
#set_property -dict { PACKAGE_PIN D10   IOSTANDARD LVCMOS33 } [get_ports { ETH_RXD[1] }]; #IO_L19N_T3_VREF_16 Sch=eth_rxd[1]
#set_property -dict { PACKAGE_PIN B9    IOSTANDARD LVCMOS33 } [get_ports { ETH_TXEN }]; #IO_L11N_T1_SRCC_16 Sch=eth_txen
#set_property -dict { PACKAGE_PIN A10   IOSTANDARD LVCMOS33 } [get_ports { ETH_TXD[0] }]; #IO_L14P_T2_SRCC_16 Sch=eth_txd[0]
#set_property -dict { PACKAGE_PIN A8    IOSTANDARD LVCMOS33 } [get_ports { ETH_TXD[1] }]; #IO_L12N_T1_MRCC_16 Sch=eth_txd[1]
#set_property -dict { PACKAGE_PIN D5    IOSTANDARD LVCMOS33 } [get_ports { ETH_REFCLK }]; #IO_L11P_T1_SRCC_35 Sch=eth_refclk
#set_property -dict { PACKAGE_PIN B8    IOSTANDARD LVCMOS33 } [get_ports { ETH_INTN }]; #IO_L12P_T1_MRCC_16 Sch=eth_intn


##Quad SPI Flash

#set_property -dict { PACKAGE_PIN K17   IOSTANDARD LVCMOS33 } [get_ports { QSPI_DQ[0] }]; #IO_L1P_T0_D00_MOSI_14 Sch=qspi_dq[0]
#set_property -dict { PACKAGE_PIN K18   IOSTANDARD LVCMOS33 } [get_ports { QSPI_DQ[1] }]; #IO_L1N_T0_D01_DIN_14 Sch=qspi_dq[1]
#set_property -dict { PACKAGE_PIN L14   IOSTANDARD LVCMOS33 } [get_ports { QSPI_DQ[2] }]; #IO_L2P_T0_D02_14 Sch=qspi_dq[2]
#set_property -dict { PACKAGE_PIN M14   IOSTANDARD LVCMOS33 } [get_ports { QSPI_DQ[3] }]; #IO_L2N_T0_D03_14 Sch=qspi_dq[3]
#set_property -dict { PACKAGE_PIN L13   IOSTANDARD LVCMOS33 } [get_ports { QSPI_CSN }]; #IO_L6P_T0_FCS_B_14 Sch=qspi_csn














connect_debug_port u_ila_0/clk [get_nets [list design_1_i/clk_wiz_0/inst/clk_out100]]
connect_debug_port u_ila_0/probe0 [get_nets [list {design_1_i/I2C_Multi_Byte_Master_0/U0/byte_count[0]} {design_1_i/I2C_Multi_Byte_Master_0/U0/byte_count[1]} {design_1_i/I2C_Multi_Byte_Master_0/U0/byte_count[2]} {design_1_i/I2C_Multi_Byte_Master_0/U0/byte_count[3]} {design_1_i/I2C_Multi_Byte_Master_0/U0/byte_count[4]}]]
connect_debug_port u_ila_0/probe1 [get_nets [list {design_1_i/I2C_Multi_Byte_Master_0/U0/s_state_debug[0]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_state_debug[1]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_state_debug[2]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_state_debug[3]}]]
connect_debug_port u_ila_0/probe2 [get_nets [list {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_reg_addr[0]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_reg_addr[1]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_reg_addr[2]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_reg_addr[3]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_reg_addr[4]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_reg_addr[5]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_reg_addr[6]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_reg_addr[7]}]]
connect_debug_port u_ila_0/probe3 [get_nets [list {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[0]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[1]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[2]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[3]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[4]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[5]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[6]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[7]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[8]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[9]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[10]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[11]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[12]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[13]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[14]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[15]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[16]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[17]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[18]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[19]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[20]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[21]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[22]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[23]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[24]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[25]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[26]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[27]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[28]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[29]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[30]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_1[31]}]]
connect_debug_port u_ila_0/probe4 [get_nets [list {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[0]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[1]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[2]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[3]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[4]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[5]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[6]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[7]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[8]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[9]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[10]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[11]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[12]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[13]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[14]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[15]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[16]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[17]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[18]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[19]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[20]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[21]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[22]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[23]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[24]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[25]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[26]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[27]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[28]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[29]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[30]} {design_1_i/I2C_Multi_Byte_Master_0/U0/s_data_read_0[31]}]]
connect_debug_port u_ila_0/probe5 [get_nets [list {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_addr[0]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_addr[1]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_addr[2]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_addr[3]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_addr[4]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_addr[5]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_addr[6]} {design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_addr[7]}]]
connect_debug_port u_ila_0/probe6 [get_nets [list {design_1_i/I2C_Multi_Byte_Master_0/U0/data_counter[0]} {design_1_i/I2C_Multi_Byte_Master_0/U0/data_counter[1]} {design_1_i/I2C_Multi_Byte_Master_0/U0/data_counter[2]} {design_1_i/I2C_Multi_Byte_Master_0/U0/data_counter[3]}]]
connect_debug_port u_ila_0/probe7 [get_nets [list design_1_i/I2C_Multi_Byte_Master_0/U0/I2C_start]]
connect_debug_port u_ila_0/probe8 [get_nets [list design_1_i/I2C_Multi_Byte_Master_0/U0/s_busy]]
connect_debug_port u_ila_0/probe9 [get_nets [list design_1_i/I2C_Multi_Byte_Master_0/U0/s_i2c_nack]]
connect_debug_port u_ila_0/probe10 [get_nets [list design_1_i/I2C_Multi_Byte_Master_0/U0/s_read_ready]]
connect_debug_port u_ila_0/probe11 [get_nets [list design_1_i/I2C_Multi_Byte_Master_0/U0/s_sda_oe]]
connect_debug_port u_ila_0/probe12 [get_nets [list design_1_i/I2C_Multi_Byte_Master_0/U0/s_sda_out]]
connect_debug_port u_ila_0/probe13 [get_nets [list design_1_i/I2C_Multi_Byte_Master_0/U0/SCL_OUT]]
connect_debug_port u_ila_0/probe14 [get_nets [list design_1_i/I2C_Multi_Byte_Master_0/U0/SDA_IN]]
connect_debug_port dbg_hub/clk [get_nets u_ila_0_clk_out100]


connect_debug_port u_ila_0/probe3 [get_nets [list {I2C_Master/s_data_read_1[0]} {I2C_Master/s_data_read_1[1]} {I2C_Master/s_data_read_1[2]} {I2C_Master/s_data_read_1[3]} {I2C_Master/s_data_read_1[4]} {I2C_Master/s_data_read_1[5]} {I2C_Master/s_data_read_1[6]} {I2C_Master/s_data_read_1[7]} {I2C_Master/s_data_read_1[8]} {I2C_Master/s_data_read_1[9]} {I2C_Master/s_data_read_1[10]} {I2C_Master/s_data_read_1[11]} {I2C_Master/s_data_read_1[12]} {I2C_Master/s_data_read_1[13]} {I2C_Master/s_data_read_1[14]} {I2C_Master/s_data_read_1[15]} {I2C_Master/s_data_read_1[16]} {I2C_Master/s_data_read_1[17]} {I2C_Master/s_data_read_1[18]} {I2C_Master/s_data_read_1[19]} {I2C_Master/s_data_read_1[20]} {I2C_Master/s_data_read_1[21]} {I2C_Master/s_data_read_1[22]} {I2C_Master/s_data_read_1[23]} {I2C_Master/s_data_read_1[24]} {I2C_Master/s_data_read_1[25]} {I2C_Master/s_data_read_1[26]} {I2C_Master/s_data_read_1[27]} {I2C_Master/s_data_read_1[28]} {I2C_Master/s_data_read_1[29]} {I2C_Master/s_data_read_1[30]} {I2C_Master/s_data_read_1[31]}]]

connect_debug_port u_ila_0/probe5 [get_nets [list {I2C_Master/s_data_read_0[0]} {I2C_Master/s_data_read_0[1]} {I2C_Master/s_data_read_0[2]} {I2C_Master/s_data_read_0[3]} {I2C_Master/s_data_read_0[4]} {I2C_Master/s_data_read_0[5]} {I2C_Master/s_data_read_0[6]} {I2C_Master/s_data_read_0[7]} {I2C_Master/s_data_read_0[8]} {I2C_Master/s_data_read_0[9]} {I2C_Master/s_data_read_0[10]} {I2C_Master/s_data_read_0[11]} {I2C_Master/s_data_read_0[12]} {I2C_Master/s_data_read_0[13]} {I2C_Master/s_data_read_0[14]} {I2C_Master/s_data_read_0[15]} {I2C_Master/s_data_read_0[16]} {I2C_Master/s_data_read_0[17]} {I2C_Master/s_data_read_0[18]} {I2C_Master/s_data_read_0[19]} {I2C_Master/s_data_read_0[20]} {I2C_Master/s_data_read_0[21]} {I2C_Master/s_data_read_0[22]} {I2C_Master/s_data_read_0[23]} {I2C_Master/s_data_read_0[24]} {I2C_Master/s_data_read_0[25]} {I2C_Master/s_data_read_0[26]} {I2C_Master/s_data_read_0[27]} {I2C_Master/s_data_read_0[28]} {I2C_Master/s_data_read_0[29]} {I2C_Master/s_data_read_0[30]} {I2C_Master/s_data_read_0[31]}]]






connect_debug_port u_ila_0/probe5 [get_nets [list {I2C_Master/s_state_debug[0]} {I2C_Master/s_state_debug[1]} {I2C_Master/s_state_debug[2]} {I2C_Master/s_state_debug[3]}]]









create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 16384 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list clock_100_IBUF_BUFG]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 17 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {I2C_Read_Data_Storage/results[9][0]} {I2C_Read_Data_Storage/results[9][1]} {I2C_Read_Data_Storage/results[9][2]} {I2C_Read_Data_Storage/results[9][3]} {I2C_Read_Data_Storage/results[9][4]} {I2C_Read_Data_Storage/results[9][5]} {I2C_Read_Data_Storage/results[9][6]} {I2C_Read_Data_Storage/results[9][7]} {I2C_Read_Data_Storage/results[9][8]} {I2C_Read_Data_Storage/results[9][9]} {I2C_Read_Data_Storage/results[9][10]} {I2C_Read_Data_Storage/results[9][11]} {I2C_Read_Data_Storage/results[9][12]} {I2C_Read_Data_Storage/results[9][13]} {I2C_Read_Data_Storage/results[9][14]} {I2C_Read_Data_Storage/results[9][15]} {I2C_Read_Data_Storage/results[9][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 17 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {I2C_Read_Data_Storage/results[10][0]} {I2C_Read_Data_Storage/results[10][1]} {I2C_Read_Data_Storage/results[10][2]} {I2C_Read_Data_Storage/results[10][3]} {I2C_Read_Data_Storage/results[10][4]} {I2C_Read_Data_Storage/results[10][5]} {I2C_Read_Data_Storage/results[10][6]} {I2C_Read_Data_Storage/results[10][7]} {I2C_Read_Data_Storage/results[10][8]} {I2C_Read_Data_Storage/results[10][9]} {I2C_Read_Data_Storage/results[10][10]} {I2C_Read_Data_Storage/results[10][11]} {I2C_Read_Data_Storage/results[10][12]} {I2C_Read_Data_Storage/results[10][13]} {I2C_Read_Data_Storage/results[10][14]} {I2C_Read_Data_Storage/results[10][15]} {I2C_Read_Data_Storage/results[10][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 17 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {I2C_Read_Data_Storage/results[2][0]} {I2C_Read_Data_Storage/results[2][1]} {I2C_Read_Data_Storage/results[2][2]} {I2C_Read_Data_Storage/results[2][3]} {I2C_Read_Data_Storage/results[2][4]} {I2C_Read_Data_Storage/results[2][5]} {I2C_Read_Data_Storage/results[2][6]} {I2C_Read_Data_Storage/results[2][7]} {I2C_Read_Data_Storage/results[2][8]} {I2C_Read_Data_Storage/results[2][9]} {I2C_Read_Data_Storage/results[2][10]} {I2C_Read_Data_Storage/results[2][11]} {I2C_Read_Data_Storage/results[2][12]} {I2C_Read_Data_Storage/results[2][13]} {I2C_Read_Data_Storage/results[2][14]} {I2C_Read_Data_Storage/results[2][15]} {I2C_Read_Data_Storage/results[2][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 17 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {I2C_Read_Data_Storage/results[11][0]} {I2C_Read_Data_Storage/results[11][1]} {I2C_Read_Data_Storage/results[11][2]} {I2C_Read_Data_Storage/results[11][3]} {I2C_Read_Data_Storage/results[11][4]} {I2C_Read_Data_Storage/results[11][5]} {I2C_Read_Data_Storage/results[11][6]} {I2C_Read_Data_Storage/results[11][7]} {I2C_Read_Data_Storage/results[11][8]} {I2C_Read_Data_Storage/results[11][9]} {I2C_Read_Data_Storage/results[11][10]} {I2C_Read_Data_Storage/results[11][11]} {I2C_Read_Data_Storage/results[11][12]} {I2C_Read_Data_Storage/results[11][13]} {I2C_Read_Data_Storage/results[11][14]} {I2C_Read_Data_Storage/results[11][15]} {I2C_Read_Data_Storage/results[11][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 17 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {I2C_Read_Data_Storage/results[1][0]} {I2C_Read_Data_Storage/results[1][1]} {I2C_Read_Data_Storage/results[1][2]} {I2C_Read_Data_Storage/results[1][3]} {I2C_Read_Data_Storage/results[1][4]} {I2C_Read_Data_Storage/results[1][5]} {I2C_Read_Data_Storage/results[1][6]} {I2C_Read_Data_Storage/results[1][7]} {I2C_Read_Data_Storage/results[1][8]} {I2C_Read_Data_Storage/results[1][9]} {I2C_Read_Data_Storage/results[1][10]} {I2C_Read_Data_Storage/results[1][11]} {I2C_Read_Data_Storage/results[1][12]} {I2C_Read_Data_Storage/results[1][13]} {I2C_Read_Data_Storage/results[1][14]} {I2C_Read_Data_Storage/results[1][15]} {I2C_Read_Data_Storage/results[1][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 17 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {I2C_Read_Data_Storage/results[3][0]} {I2C_Read_Data_Storage/results[3][1]} {I2C_Read_Data_Storage/results[3][2]} {I2C_Read_Data_Storage/results[3][3]} {I2C_Read_Data_Storage/results[3][4]} {I2C_Read_Data_Storage/results[3][5]} {I2C_Read_Data_Storage/results[3][6]} {I2C_Read_Data_Storage/results[3][7]} {I2C_Read_Data_Storage/results[3][8]} {I2C_Read_Data_Storage/results[3][9]} {I2C_Read_Data_Storage/results[3][10]} {I2C_Read_Data_Storage/results[3][11]} {I2C_Read_Data_Storage/results[3][12]} {I2C_Read_Data_Storage/results[3][13]} {I2C_Read_Data_Storage/results[3][14]} {I2C_Read_Data_Storage/results[3][15]} {I2C_Read_Data_Storage/results[3][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 17 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list {I2C_Read_Data_Storage/results[6][0]} {I2C_Read_Data_Storage/results[6][1]} {I2C_Read_Data_Storage/results[6][2]} {I2C_Read_Data_Storage/results[6][3]} {I2C_Read_Data_Storage/results[6][4]} {I2C_Read_Data_Storage/results[6][5]} {I2C_Read_Data_Storage/results[6][6]} {I2C_Read_Data_Storage/results[6][7]} {I2C_Read_Data_Storage/results[6][8]} {I2C_Read_Data_Storage/results[6][9]} {I2C_Read_Data_Storage/results[6][10]} {I2C_Read_Data_Storage/results[6][11]} {I2C_Read_Data_Storage/results[6][12]} {I2C_Read_Data_Storage/results[6][13]} {I2C_Read_Data_Storage/results[6][14]} {I2C_Read_Data_Storage/results[6][15]} {I2C_Read_Data_Storage/results[6][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 17 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list {I2C_Read_Data_Storage/results[7][0]} {I2C_Read_Data_Storage/results[7][1]} {I2C_Read_Data_Storage/results[7][2]} {I2C_Read_Data_Storage/results[7][3]} {I2C_Read_Data_Storage/results[7][4]} {I2C_Read_Data_Storage/results[7][5]} {I2C_Read_Data_Storage/results[7][6]} {I2C_Read_Data_Storage/results[7][7]} {I2C_Read_Data_Storage/results[7][8]} {I2C_Read_Data_Storage/results[7][9]} {I2C_Read_Data_Storage/results[7][10]} {I2C_Read_Data_Storage/results[7][11]} {I2C_Read_Data_Storage/results[7][12]} {I2C_Read_Data_Storage/results[7][13]} {I2C_Read_Data_Storage/results[7][14]} {I2C_Read_Data_Storage/results[7][15]} {I2C_Read_Data_Storage/results[7][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 17 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list {I2C_Read_Data_Storage/results[4][0]} {I2C_Read_Data_Storage/results[4][1]} {I2C_Read_Data_Storage/results[4][2]} {I2C_Read_Data_Storage/results[4][3]} {I2C_Read_Data_Storage/results[4][4]} {I2C_Read_Data_Storage/results[4][5]} {I2C_Read_Data_Storage/results[4][6]} {I2C_Read_Data_Storage/results[4][7]} {I2C_Read_Data_Storage/results[4][8]} {I2C_Read_Data_Storage/results[4][9]} {I2C_Read_Data_Storage/results[4][10]} {I2C_Read_Data_Storage/results[4][11]} {I2C_Read_Data_Storage/results[4][12]} {I2C_Read_Data_Storage/results[4][13]} {I2C_Read_Data_Storage/results[4][14]} {I2C_Read_Data_Storage/results[4][15]} {I2C_Read_Data_Storage/results[4][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 17 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list {I2C_Read_Data_Storage/results[5][0]} {I2C_Read_Data_Storage/results[5][1]} {I2C_Read_Data_Storage/results[5][2]} {I2C_Read_Data_Storage/results[5][3]} {I2C_Read_Data_Storage/results[5][4]} {I2C_Read_Data_Storage/results[5][5]} {I2C_Read_Data_Storage/results[5][6]} {I2C_Read_Data_Storage/results[5][7]} {I2C_Read_Data_Storage/results[5][8]} {I2C_Read_Data_Storage/results[5][9]} {I2C_Read_Data_Storage/results[5][10]} {I2C_Read_Data_Storage/results[5][11]} {I2C_Read_Data_Storage/results[5][12]} {I2C_Read_Data_Storage/results[5][13]} {I2C_Read_Data_Storage/results[5][14]} {I2C_Read_Data_Storage/results[5][15]} {I2C_Read_Data_Storage/results[5][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 17 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list {I2C_Read_Data_Storage/results[0][0]} {I2C_Read_Data_Storage/results[0][1]} {I2C_Read_Data_Storage/results[0][2]} {I2C_Read_Data_Storage/results[0][3]} {I2C_Read_Data_Storage/results[0][4]} {I2C_Read_Data_Storage/results[0][5]} {I2C_Read_Data_Storage/results[0][6]} {I2C_Read_Data_Storage/results[0][7]} {I2C_Read_Data_Storage/results[0][8]} {I2C_Read_Data_Storage/results[0][9]} {I2C_Read_Data_Storage/results[0][10]} {I2C_Read_Data_Storage/results[0][11]} {I2C_Read_Data_Storage/results[0][12]} {I2C_Read_Data_Storage/results[0][13]} {I2C_Read_Data_Storage/results[0][14]} {I2C_Read_Data_Storage/results[0][15]} {I2C_Read_Data_Storage/results[0][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe11]
set_property port_width 17 [get_debug_ports u_ila_0/probe11]
connect_debug_port u_ila_0/probe11 [get_nets [list {I2C_Read_Data_Storage/results[8][0]} {I2C_Read_Data_Storage/results[8][1]} {I2C_Read_Data_Storage/results[8][2]} {I2C_Read_Data_Storage/results[8][3]} {I2C_Read_Data_Storage/results[8][4]} {I2C_Read_Data_Storage/results[8][5]} {I2C_Read_Data_Storage/results[8][6]} {I2C_Read_Data_Storage/results[8][7]} {I2C_Read_Data_Storage/results[8][8]} {I2C_Read_Data_Storage/results[8][9]} {I2C_Read_Data_Storage/results[8][10]} {I2C_Read_Data_Storage/results[8][11]} {I2C_Read_Data_Storage/results[8][12]} {I2C_Read_Data_Storage/results[8][13]} {I2C_Read_Data_Storage/results[8][14]} {I2C_Read_Data_Storage/results[8][15]} {I2C_Read_Data_Storage/results[8][16]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe12]
set_property port_width 4 [get_debug_ports u_ila_0/probe12]
connect_debug_port u_ila_0/probe12 [get_nets [list {I2C_Read_Data_Storage/s_I2C_NACK_COUNT[0]} {I2C_Read_Data_Storage/s_I2C_NACK_COUNT[1]} {I2C_Read_Data_Storage/s_I2C_NACK_COUNT[2]} {I2C_Read_Data_Storage/s_I2C_NACK_COUNT[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe13]
set_property port_width 4 [get_debug_ports u_ila_0/probe13]
connect_debug_port u_ila_0/probe13 [get_nets [list {I2C_Read_Data_Storage/s_result_index[0]} {I2C_Read_Data_Storage/s_result_index[1]} {I2C_Read_Data_Storage/s_result_index[2]} {I2C_Read_Data_Storage/s_result_index[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe14]
set_property port_width 4 [get_debug_ports u_ila_0/probe14]
connect_debug_port u_ila_0/probe14 [get_nets [list {I2C_Master/state[0]} {I2C_Master/state[1]} {I2C_Master/state[2]} {I2C_Master/state[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe15]
set_property port_width 1 [get_debug_ports u_ila_0/probe15]
connect_debug_port u_ila_0/probe15 [get_nets [list I2C_Master/s_busy]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe16]
set_property port_width 1 [get_debug_ports u_ila_0/probe16]
connect_debug_port u_ila_0/probe16 [get_nets [list I2C_Read_Data_Storage/s_I2C_All_Data_Ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe17]
set_property port_width 1 [get_debug_ports u_ila_0/probe17]
connect_debug_port u_ila_0/probe17 [get_nets [list I2C_Master/s_i2c_nack]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe18]
set_property port_width 1 [get_debug_ports u_ila_0/probe18]
connect_debug_port u_ila_0/probe18 [get_nets [list I2C_Master/s_read_ready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe19]
set_property port_width 1 [get_debug_ports u_ila_0/probe19]
connect_debug_port u_ila_0/probe19 [get_nets [list I2C_Master/s_sda_oe]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe20]
set_property port_width 1 [get_debug_ports u_ila_0/probe20]
connect_debug_port u_ila_0/probe20 [get_nets [list I2C_Master/s_sda_out]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe21]
set_property port_width 1 [get_debug_ports u_ila_0/probe21]
connect_debug_port u_ila_0/probe21 [get_nets [list I2C_Master/SCL_OUT]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe22]
set_property port_width 1 [get_debug_ports u_ila_0/probe22]
connect_debug_port u_ila_0/probe22 [get_nets [list I2C_Master/SDA_IN]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clock_100_IBUF_BUFG]
