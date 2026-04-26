module vending_machine (
    input  wire        clk,
    input  wire        rst,
    input  wire [1:0]  in,
    output reg         out,
    output reg  [1:0]  change
);

    parameter s0 = 2'b00;
    parameter s1 = 2'b01;
    parameter s2 = 2'b10;

    reg [1:0] c_state, n_state;
    reg [7:0] count_clk;
    reg [2:0] count_sec;

    always @(posedge clk or posedge rst) begin
        if (rst)
            c_state <= 2'b00;
        else
            c_state <= n_state;
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count_clk <= 8'd0;
            count_sec <= 3'd0;
        end else if (c_state != n_state) begin
            count_clk <= 8'd0;
            count_sec <= 3'd0;
        end else if (count_clk == 8'd255) begin
            count_clk <= 8'd0;
            count_sec <= (count_sec == 3'd4) ? 3'd4 : count_sec + 3'd1;
        end else begin
            count_clk <= count_clk + 8'd1;
        end 
    end

    always @(*) begin
       n_state = c_state;
        out     = 1'b0;
        change  = 2'b00;
        case (c_state)
            s0: begin
                case (in)
                    2'b01:   n_state = s1;
                    2'b10:   n_state = s2;
                    default: n_state = s0;
                endcase
            end

            s1: begin
                case (in)
                    2'b00: begin
                        if (count_sec == 3'd4) begin
                            n_state = s0;
                            change  = 2'b01;
                        end
                    end
                    2'b01:   n_state = s2;
                    2'b10: begin
                        n_state = s0;
                        out     = 1'b1;
                    end
                    default: n_state = s1;
                endcase
            end

            s2: begin
                case (in)
                    2'b00: begin
                        if (count_sec == 3'd4) begin
                            n_state = s0;
                            change  = 2'b10;
                        end
                    end
                    2'b01: begin
                        n_state = s0;
                        out     = 1'b1;
                    end
                    2'b10: begin
                        n_state = s0;
                        out     = 1'b1;
                        change  = 2'b01;
                    end
                    default: n_state = s2;
                endcase
            end

            default: n_state = s0;
        endcase
    end

endmodule