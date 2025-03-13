/*Copyright 2020-2021 T-Head Semiconductor Co., Ltd.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

`define E906


`include "had_drv.svh"
`timescale 1ns/100ps

module tb();
reg                 clk;
reg                 clk_32M;
wire                apb_clk;
reg                 rst_b;
// Rst
wire                por_n;
// Wake-up
wire                wakeup;
// Interrupt
wire                ext_int;
wire                cpu_nmi;
// JTAG
reg                 jtg_tclk;
reg                 jtg_trstn;
wire                jtg_tdi;
wire                jtg_tms;
wire                jtg_tdo;
// QSPI MEM
wire                flash_csb;
wire                flash_clk;
wire                flash_IO0;
wire                flash_IO1;
wire                flash_IO2;
wire                flash_IO3;
// GPIO
wire    [31:0]      gpioA;
wire    [31:0]      gpioB;
// ETH0
wire                phy0_rst;
reg                 eth0_mtx_clk;
wire    [3:0]       eth0_mtxd;
wire                eth0_mtxen;
reg                 eth0_mrx_clk;
wire    [3:0]       eth0_mrxd;
wire                eth0_mrxdv;
wire                eth0_mrxerr;
wire                eth0_mcoll;
wire                eth0_mcrs;
wire                eth0_mdc;
wire                eth0_mdio;
// ETH1
reg                 eth1_mtx_clk;
reg                 eth1_mrx_clk;
// CAN TEST
wire                can0_txd;
wire                can1_txd;
wire                can_rxd ;

assign  can_rxd = (can0_txd === 1'bz ? 1'b1 : can0_txd) & (can1_txd === 1'bz ? 1'b1 : can1_txd);
/**************************************************************************************************
 *@block name:  choose bootrom mode
 *@description: RAM_MODE:   Skip the bootloader and boot the program from RAM 0x20000000
                FLASH_MODE: Skip the bootloader and boot the program from FLASH 0x08000000
                BOOT_MODE:  Start in bootloader mode and internally specify whether
                to execute a FLASH or RAM programming
 **************************************************************************************************/

//`define RAM_MODE
//`define FLASH_MODE
//`define BOOT_MODE

`ifdef RAM_MODE
  assign  gpioA[2]  = 0;
  assign  gpioA[3]  = 1;
  `define HAS_RAM_CODE
`elsif FLASH_MODE
  assign  gpioA[2]  = 1;
  assign  gpioA[3]  = 1;
  `define HAS_FLASH_CODE
`elsif BOOT_MODE
  assign  gpioA[2]  = 1;
  assign  gpioA[3]  = 0;
  `define HAS_RAM_CODE
`endif


// Select a baud rate of programming in BOOT_MODE
//`define BAUDRATE_9600
//`define BAUDRATE_115200
//`define BAUDRATE_500K
`define BAUDRATE_3M     // To accelerate simulation,set to 3M from 1M

`ifdef BAUDRATE_9600
assign  gpioA[0]  = 0;
assign  gpioA[1]  = 0;
`elsif BAUDRATE_115200
assign  gpioA[0]  = 1;
assign  gpioA[1]  = 0;
`elsif BAUDRATE_500K
assign  gpioA[0]  = 0;
assign  gpioA[1]  = 1;
`elsif BAUDRATE_3M
assign  gpioA[0]  = 1;
assign  gpioA[1]  = 1;
`endif


// Indicate the source of the data
`ifdef HAS_RAM_CODE
    `define RAM_CODE_FILE "../../../sim/cases/21_FreeRTOS/Obj/testcase.hex"
    `define RAM_SIZE_FILE "../../../sim/cases/21_FreeRTOS/Obj/bin_size"
    `define byte_num        80
    `define byte_num_set    96
`endif

`ifdef HAS_FLASH_CODE
    `define FLASH_CODE_FILE "../../../sim/cases/21_FreeRTOS/Obj/testcase.hex"
    `define flash_code_byte_num    80
    `define flash_code_byte_256    256
`endif


/**************************************************************************************************
 *@block name:  Clock / rst Generator
 *@description:
 **************************************************************************************************/
initial begin
  clk =0;
  forever begin
    #(`CLK_PERIOD/2) clk = ~clk;
  end
end

initial begin
  clk_32M =0;
  forever begin
    #(`CLK_32M_PERIOD/2) clk_32M = ~clk_32M;
  end
end

initial begin
  jtg_tclk = 0;
  forever begin
    #(`TCLK_PERIOD/2) jtg_tclk = ~jtg_tclk;
  end
end

assign apb_clk = clk;

initial begin
  eth0_mtx_clk =0;
  eth0_mrx_clk =0;
  eth1_mtx_clk =0;
  eth1_mrx_clk =0;
  forever begin
    #20;
    eth0_mtx_clk = ~eth0_mtx_clk;
    eth0_mrx_clk = ~eth0_mrx_clk;
    eth1_mtx_clk = ~eth1_mtx_clk;
    eth1_mrx_clk = ~eth1_mrx_clk;
  end
end

initial force tb.x_soc_pad.x_soc.x_subsys_eth0.ETH_mtx_clk_pad_i = eth0_mtx_clk;
initial force tb.x_soc_pad.x_soc.x_subsys_eth0.ETH_mrx_clk_pad_i = eth0_mrx_clk;
initial force tb.x_soc_pad.x_soc.x_subsys_eth1.ETH_mtx_clk_pad_i = eth1_mtx_clk;
initial force tb.x_soc_pad.x_soc.x_subsys_eth1.ETH_mrx_clk_pad_i = eth1_mrx_clk;

initial begin
  rst_b = 1;
  #100;
  rst_b = 0;
  #100;
  rst_b = 1;
end

initial begin
  jtg_trstn = 1;
  #100;
  jtg_trstn = 0;
  #100;
  jtg_trstn = 1;
end

assign jtg_tdi = 1'b0;


/**************************************************************************************************
 *@block name:  boot_uart
 *@description: UART for program  burning
 **************************************************************************************************/
 /*********uard send code****************/
reg         tx_en = 0;
reg [7:0]   tx_data = 0;
wire        uart_rxd;
wire        uart_txd;
wire        tx_done;
wire        rx_done;
wire[7:0]   rx_data;

reg [7:0]   rx_data_r = 0;
uart_monitor x_uart_monitor (
    .clk_fpga   (apb_clk  ),
    .rst_n      (rst_b    ),
    .tx_en      (tx_en    ),
    .tx_data    (tx_data  ),
    .uart_rxd   (uart_txd ),
    .tx_done    (tx_done  ),
    .led        (         ),
    .rx_done    (rx_done  ),
    .uart_txd   (uart_rxd ),
    .rx_data    (rx_data  )
    );

/**************************************************************************************************
 *@block name: Program RAM
 *@description: if define BOOT_MODE and HAS_RAM_CODE, simulating the program burning to RAM
 **************************************************************************************************/
`ifdef BOOT_MODE
`ifdef HAS_RAM_CODE
    `define SOC_RAM_AW      tb.x_soc_pad.x_soc.x_subsys_mem.RAM_AW
    `define SOC_RAM_SIZE    2**`SOC_RAM_AW

    reg [7:0] RAM_CODE_MEM [0:`SOC_RAM_SIZE];
    reg [31:0] RAM_boot_addr;

    reg [7:0] bin_size [0:3];  // Read the size of hex file
    reg [31:0] bin_size_r;
    integer length_byte;

initial begin
  $readmemh(`RAM_CODE_FILE, RAM_CODE_MEM);
  // Save the size of the hex file in hexadecimal
  $readmemh(`RAM_SIZE_FILE,bin_size);

  bin_size_r = {bin_size[0], bin_size[1], bin_size[2], bin_size[3]};
  RAM_boot_addr = 32'd0;
  tx_en     = 0;
  tx_data   = 0;
  @(posedge rx_done);
  rx_data_r = rx_data;

  if(rx_data_r == 8'h55)begin
    $display("Already received 0x55, start sending 0xaa\n");
    @(negedge apb_clk);
    tx_data = 8'haa;
    tx_en   = 1;
    @(negedge apb_clk);
    tx_en   = 0;
    @(negedge tx_done);
    $display("Start sending length information \n");
    for(length_byte = 3; length_byte >=0; length_byte = length_byte-1)begin
      @(negedge apb_clk);
      tx_data = bin_size[length_byte];
      tx_en   = 1;
      @(negedge apb_clk);
      tx_en   = 0;
      @(negedge tx_done);
    end
    $display("The number of bytes in the hex file is 32'h%h\n", bin_size_r);
    $display("Start sending data\n");
    forever begin
      @(negedge apb_clk);
      tx_data = RAM_CODE_MEM[RAM_boot_addr];
      tx_en   = 1;
      @(negedge apb_clk);
      tx_en   = 0;
      @(negedge tx_done);
      $display("RAM_boot_addr %d \n",RAM_boot_addr);
      RAM_boot_addr = RAM_boot_addr + 1;
      if (RAM_boot_addr == bin_size_r )
        break;
    end
  end
  else begin
    $display("ERROR: Don't get command 0x55 \n");
    $stop;
  end
  $display("INFO: Boot code sending completed, jump to RAM ");
end
`endif
`endif


/**************************************************************************************************
 *@block name:  RAM/Flash Init
 *@description: When defining RAM_MODE, load the program directly into RAM and execute it
 **************************************************************************************************/

`ifdef TARGET_FPGA
  `define SOC_RAM         tb.x_soc_pad.x_soc.x_subsys_mem.x_ahb_ram_ctrl.ram_inst.ram_inst
  `define SOC_RAM_AW      tb.x_soc_pad.x_soc.x_subsys_mem.RAM_AW
  `define SOC_RAM_SIZE    2**`SOC_RAM_AW
  integer i;
  reg [7:0]RAM_CODE_TEMP[0:`SOC_RAM_SIZE-1];
  initial begin
    $display("Init Program wipe memory to 0\n");
    for(i=0; i<`SOC_RAM_SIZE; i=i+1)begin
      `SOC_RAM.mem_array[i][31:24] = 8'h0;
      `SOC_RAM.mem_array[i][23:16] = 8'h0;
      `SOC_RAM.mem_array[i][15: 8] = 8'h0;
      `SOC_RAM.mem_array[i][ 7: 0] = 8'h0;
    end
    `ifdef RAM_MODE
      $display("INFO: Load RAM program from %s\n", `RAM_CODE_FILE);
      $display("INFO: Start to load program into RAM\n");
      $readmemh(`RAM_CODE_FILE, RAM_CODE_TEMP);
      for(i=0; i<`SOC_RAM_SIZE; i=i+1)begin
        `SOC_RAM.mem_array[i][31:24] = RAM_CODE_TEMP[4*i+3][7:0];
        `SOC_RAM.mem_array[i][23:16] = RAM_CODE_TEMP[4*i+2][7:0];
        `SOC_RAM.mem_array[i][15: 8] = RAM_CODE_TEMP[4*i+1][7:0];
        `SOC_RAM.mem_array[i][ 7: 0] = RAM_CODE_TEMP[4*i+0][7:0];
      end
      $display("INFO: Finish to load program into RAM\n");
    `endif
  end
`elsif TARGET_TSMC40LP
  `define TSMC_RAM tb.x_soc_pad.x_soc.x_subsys_mem.x_ahb_ram_ctrl
  parameter numWord = 16384;
  parameter numWordAddr = 14;
  parameter numCMAddr = 4;
  reg [31:0] PRELOAD[0:16384*2-1];
  reg [numWordAddr-numCMAddr-1:0] row_tmp;
  reg [numCMAddr-1:0] col_tmp;
  reg [7:0] PRELOAD_TEMP[0:numWord*8-1];
  integer i,t;
  initial begin
    $display("Init Program wipe memory to 0\n");
    for(i = 0; i < numWord; i = i + 1)begin
      {row_tmp, col_tmp} = i;
      `TSMC_RAM.tsmc_ram0.MEMORY[row_tmp][col_tmp] = 32'h0;
      `TSMC_RAM.tsmc_ram1.MEMORY[row_tmp][col_tmp] = 32'h0;
      `TSMC_RAM.tsmc_ram2.MEMORY[row_tmp][col_tmp] = 32'h0;
      `TSMC_RAM.tsmc_ram3.MEMORY[row_tmp][col_tmp] = 32'h0;
      `TSMC_RAM.tsmc_ram4.MEMORY[row_tmp][col_tmp] = 32'h0;
      `TSMC_RAM.tsmc_ram5.MEMORY[row_tmp][col_tmp] = 32'h0;
      `TSMC_RAM.tsmc_ram6.MEMORY[row_tmp][col_tmp] = 32'h0;
      `TSMC_RAM.tsmc_ram7.MEMORY[row_tmp][col_tmp] = 32'h0;
    end
    `ifdef RAM_MODE
      $display("INFO: Load RAM program from %s", `RAM_CODE_FILE);
      $display("INFO: Start to load program into RAM\n");
      $readmemh(`RAM_CODE_FILE, PRELOAD_TEMP);
      for(t=0; t < numWord*2; t = t +1)begin
        PRELOAD[t][31:24] = PRELOAD_TEMP[4*t+3][7:0];
        PRELOAD[t][23:16] = PRELOAD_TEMP[4*t+2][7:0];
        PRELOAD[t][15: 8] = PRELOAD_TEMP[4*t+1][7:0];
        PRELOAD[t][ 7: 0] = PRELOAD_TEMP[4*t+0][7:0];
      end
      for(i = 0; i < numWord; i = i + 1)begin
        {row_tmp, col_tmp} = i;
        `TSMC_RAM.tsmc_ram0.MEMORY[row_tmp][col_tmp] = PRELOAD[i];          // ram0 0-64KB
      end
      for(i = 0; i < numWord; i = i + 1)begin
        {row_tmp, col_tmp} = i;
        `TSMC_RAM.tsmc_ram1.MEMORY[row_tmp][col_tmp] = PRELOAD[i+numWord];  // ram1 64-128KB
      end
      //`TSMC_RAM.tsmc_ram0.printMemory;
      $display("INFO: Finish to load program into RAM\n");
    `endif
  end
`endif

`ifdef FLASH_MODE
  `define SOC_FLASH       tb.x_flash_model.memory
  initial begin
    $display("Wipe FLASH memory to 8'hff\n");
    for(integer i = 0; i < 32'h100000; i = i +1)begin
      `SOC_FLASH[i] = 8'hff;
    end
    $display("INFO: Load FLASH program from %s", `FLASH_CODE_FILE);
    $display("INFO: Start to load program into FLASH\n");
    $readmemh(`FLASH_CODE_FILE, `SOC_FLASH);
    $display("INFO: Finish to load program into FLASH\n");
  end
`endif


/**************************************************************************************************
 *@block name:  Simulation Block
 *@description:
 **************************************************************************************************/
// Reaching the max simulation time.
reg [31:0] ins_counter;
integer FILE;
initial
begin
#`MAX_RUN_TIME;
  $display("**********************************************");
  $display("*   meeting max simulation time, stop!       *");
  $display("**********************************************");
  FILE = $fopen("run_case.report","w");
  $fdisplay(FILE,"TEST FAIL");
$finish;
end

// No instrunction retired in the last `LAST_CYCLE cycles
reg [31:0] retire_inst_in_period;
reg [31:0] cycle_count;
`define LAST_CYCLE 50000
always @(posedge clk or negedge rst_b)
begin
  if(!rst_b)
    cycle_count[31:0] <= 32'b1;
  else 
    cycle_count[31:0] <= cycle_count[31:0] + 1'b1;
end


always @(posedge clk or negedge rst_b)
begin
  if(!rst_b) //reset to zero
    retire_inst_in_period[31:0] <= 32'b0;
  else if( (cycle_count[31:0] % `LAST_CYCLE) == 0)//check and reset retire_inst_in_period every 50000 cycles
  begin
    if(retire_inst_in_period[31:0] == 0)begin
      $display("*************************************************************");
      $display("* Error: There is no instructions retired in the last %d cycles! *", `LAST_CYCLE);
      $display("*              Simulation Fail and Finished!                *");
      $display("*************************************************************");
      #10;
      FILE = $fopen("run_case.report","w");
      $fdisplay(FILE,"TEST FAIL");

      $finish;
    end
    retire_inst_in_period[31:0] <= 32'b0;
  end
  else if(tb.x_soc_pad.x_soc.x_subsys_e906.biu_pad_retire)
    retire_inst_in_period[31:0] <= retire_inst_in_period[31:0] + 1'b1;
end


//Dumping Control
`ifdef DUMPVCD
  initial begin
    $dumpfile("test.vcd");
    $dumpvars;
  end
`endif

initial begin
  $fsdbDumpfile("tb.fsdb");
  $fsdbDumpvars(0,tb,"+functions");
  $fsdbDumpvars(0,tb.x_flash_model.page_latch);
end

/**************************************************************************************************
 *@block name:  module Instance
 *@description:
 **************************************************************************************************/

// Instantiate soc_pad
soc_pad x_soc_pad (
  // System
  .clk_96M_i       (clk                  ),
  .clk_32K_i       (clk_32M              ),
  .por_n_i         (1'b1                 ),
  .rst_n_i         (rst_b                ),
  // Wake up
  .wakeup_i        (1'b0                 ),
  // Interrupt
  .ext_int_i       (1'b1                 ),
  .cpu_nmi_i       (1'b0                 ),
  // JTAG
  .jtag_trstn_i    (jtg_trstn            ),
  .jtag_tclk_i     (jtg_tclk             ),
  .jtag_tdi_i      (jtg_tdi              ),
  .jtag_tdo_o      (jtg_tdo              ),
  .jtag_tms_i      (jtg_tms              ),
  // Peripherals IO
  .gpioa           (gpioA                ),
  .gpiob           (gpioB                ),
  .uart0_rxd_i     (uart_rxd             ),
  .uart0_txd_o     (uart_txd             ),
  .can0_rxd_i      (can_rxd              ),
  .can0_txd_o      (can0_txd             ),
  .can1_rxd_i      (can_rxd              ),
  .can1_txd_o      (can1_txd             ),
  // FLASH IO
  .flash_csb_o     (flash_csb            ),
  .flash_clk_o     (flash_clk            ),
  .flash_io0       (flash_IO0            ),
  .flash_io1       (flash_IO1            ),
  .flash_io2       (flash_IO2            ),
  .flash_io3       (flash_IO3            ),
  // ETH0 MAC IO
  .phy0_rst_o      (phy0_rst             ),
  .eth0_mtx_clk_i  (eth0_mtx_clk         ),
  .eth0_mtxd_o     (eth0_mtxd            ),
  .eth0_mtxen_o    (eth0_mtxen           ),
  .eth0_mrx_clk_i  (eth0_mrx_clk         ),
  .eth0_mrxd_i     (eth0_mrxd            ),
  .eth0_mrxdv_i    (eth0_mrxdv           ),
  .eth0_mrxerr_i   (eth0_mrxerr          ),
  .eth0_mcoll_i    (eth0_mcoll           ),
  .eth0_mcrs_i     (eth0_mcrs            ),
  .eth0_mdc_o      (eth0_mdc             ),
  .eth0_md_io      (eth0_mdio            )
);


W25Q128JVxIM x_flash_model(
    .CSn        (   flash_csb   ),
    .CLK        (   flash_clk   ),
    .DIO        (   flash_IO0   ),
    .DO         (   flash_IO1   ),
    .WPn        (   flash_IO2   ),
    .HOLDn      (   flash_IO3   )
);

gpr_monitor x_gpr_monitor();


/**************************************************************************************************
 *@block name: UART sim
 *@description:
 **************************************************************************************************/

  // Connect UART1 UART2
  assign gpioA[12] = gpioA[15];
  assign gpioA[14] = gpioA[13];
  // Connect UART3 UART4
  assign gpioA[16] = gpioA[19];
  assign gpioA[18] = gpioA[17];
  // Connect UART5 UART6
  assign gpioA[20] = gpioA[23];
  assign gpioA[22] = gpioA[21];

/**************************************************************************************************
 *@block name: SPI sim
 *@description:
 **************************************************************************************************/
/*
  wire          spi_slave_hold;
  wire          spi_slave_cpol;
  wire          spi_slave_cpha;
  wire   [15:0] spi_slave_data;

  wire          sim_spi0_cs0;
  wire          sim_spi0_miso;
  wire          sim_spi0_mosi;
  wire          sim_spi0_clk;
  assign        sim_spi0_cs0    = gpioA[27];
  assign        gpioA[26]       = sim_spi0_miso;
  assign        sim_spi0_mosi   = gpioA[25];
  assign        sim_spi0_clk    = gpioA[24];


spi_slave
  #( .DATA_WIDTH             (              )
    )
  spi_slave0(
    .INPUT_SAMPLE_AND_HOLD  (spi_slave_hold),
    .CPOL                   (spi_slave_cpol),
    .CPHA                   (spi_slave_cpha),

    .datai    (spi_slave_data),
    .datao    (              ),

    .dout     (sim_spi0_miso ),
    .din      (sim_spi0_mosi ),
    .csb      (sim_spi0_cs0  ),
    .sclk     (sim_spi0_clk  )
   );
*/
/**************************************************************************************************
 *@block name: ADVTIMER sim
 *@description:
 **************************************************************************************************/

  assign gpioA[4] = gpioA[8];
  assign gpioA[6] = gpioA[10];
/**************************************************************************************************
 *@block name: PTC sim
 *@description:
 **************************************************************************************************/
initial begin
force tb.x_soc_pad.x_soc.x_subsys_peri.ptc0.capt_pad_i = 1'b0;
force tb.x_soc_pad.x_soc.x_subsys_peri.ptc2.capt_pad_i = 1'b0;
end
  assign gpioB[6] = 1'b0;
  assign gpioB[8] = 1'b0;
  assign gpioB[10] = 1'b0;
  assign gpioB[12] = 1'b0;
  assign gpioB[9] = gpioB[7];
  assign gpioB[13] = gpioB[11];

/**************************************************************************************************
*@block name: IIC sim
*@description:
**************************************************************************************************/

  initial force tb.x_soc_pad.x_soc.x_subsys_peri.x_iic0.scl_pad_i = 1'b1;
  initial force tb.x_soc_pad.x_soc.x_subsys_peri.x_iic0.sda_pad_i = 1'b1;
  initial force tb.x_soc_pad.x_soc.x_subsys_peri.x_iic1.scl_pad_i = 1'b1;
  initial force tb.x_soc_pad.x_soc.x_subsys_peri.x_iic1.sda_pad_i = 1'b1;

endmodule
