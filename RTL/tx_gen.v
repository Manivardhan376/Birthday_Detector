`timescale 1ns / 1ps
module tx_gen(
    input  wire clk,
    input  wire rst,
    input  wire tx_ena,
    output reg  tx_bit,
    output reg  tx_valid,
    output reg  tx_done
);
    reg [9:0] data;
    reg [3:0] count;

    always @(posedge clk) begin
      if (rst) begin
            data     <= 10'd0;
            count    <= 4'd0;
            tx_bit   <= 1'b0;
            tx_valid <= 1'b0;
            tx_done  <= 1'b0;
        end
        else if (tx_ena == 1'b0) begin
            tx_bit   <= data[count];
            tx_valid <= 1'b1;
          if (count == 4'd9) begin
                count   <= 4'd0;
                data    <= data + 10'd1;
                tx_done <= 1'b1;
            end
            else begin
                count   <= count + 4'd1;
                tx_done <= 1'b0;
            end
        end
        else begin
            tx_valid <= 1'b0;
            tx_done  <= 1'b0;
        end
    end
endmodule
