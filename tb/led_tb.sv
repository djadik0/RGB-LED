`timescale 1ns/1ps

module tb_led;


  logic         clk_i;
  logic         rst_i;

  logic [15:0]  sw_i;

  logic         LED16_B;
  logic         LED16_G;
  logic         LED16_R;
  logic [7:0]   an;
  logic         ca;
  logic         cb;
  logic         cc;
  logic         cd;
  logic         ce;
  logic         cf;
  logic         cg;


  led uut (
    .clk_i    ( clk_i ),
    .rst_i    ( rst_i ),
    .sw_i     ( sw_i ),
    .LED16_B  ( LED16_B ),
    .LED16_G  ( LED16_G ),
    .LED16_R  ( LED16_R ),
    .an_o     ( an ),
    .ca_o     ( ca ),
    .cb_o     ( cb ),
    .cc_o     ( cc ),
    .cd_o     ( cd ),
    .ce_o     ( ce ),
    .cf_o     ( cf ),
    .cg_o     ( cg )
  );

  initial clk_i = 0;
  always #10 clk_i = ~clk_i;


  initial begin

    rst_i = 0;
    sw_i = 16'h0000;
    #1000;

    rst_i = 1;

    sw_i = 16'b11111_000000_00000;
    #1000;

    sw_i = 16'b00000_111111_00000;
    #1000;

    sw_i = 16'b00000_000000_11111;
    #1000;

    sw_i = 16'b00000_000000_00000;
    #100;

    sw_i = 16'hFFFF;
    #1000;


    $stop;
  end

endmodule
