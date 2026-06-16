module pl_reg #(parameter WIDTH = 32)(
    input clk, rst,
    input en,           // 1 = normal advance, 0 = stall (hold)
    input flush,        // 1 = clear to NOP
    input [WIDTH-1:0] in,
    output reg [WIDTH-1:0] out
    );

    always@(posedge clk, posedge rst)
      begin
          if(rst)
              out <= 0;
          else if(flush)
              out <= 0;
          else if(en)
              out <= in;
      end

endmodule
