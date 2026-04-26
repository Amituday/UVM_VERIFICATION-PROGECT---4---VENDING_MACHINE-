class scoreboard extends uvm_scoreboard;

    `uvm_component_utils(scoreboard)
    
      in_trans in,out; 

      int pass_count; 
      int fail_count; 

       int first=1;

   logic [1:0]c_state,n_state;
   parameter s0 = 2'b00;
    parameter s1 = 2'b01;
    parameter s2 = 2'b10;
    reg [7:0] count_clk;
    reg [2:0] count_sec;

    uvm_tlm_analysis_fifo #(in_trans)fifoin;
    uvm_tlm_analysis_fifo #(in_trans)fifoout; 

    function new(string name="scoreboard",uvm_component parent);
    super.new(name,parent);
    fifoin=new("fifoin",this);
    fifoout=new("fifoout",this);
    endfunction 

    task run_phase(uvm_phase phase);
    forever begin 
     fifoin.get(in);
     fifoout.get(out);
     predict(in , out);

    end 
    endtask

   task predict(in_trans in, in_trans out);
    bit       output1;
    bit [1:0] change;

    // STEP 1: Compute outputs from CURRENT state BEFORE advancing
    // (mirrors the combinational always@(*) block)
   n_state = c_state;
    output1 = 1'b0;
    change  = 2'b00;

    case (c_state)
        s0: begin
            case (in.in)
                2'b01:   n_state = s1;
                2'b10:   n_state = s2;
                default: n_state = s0;
            endcase
        end
        s1: begin
            case (in.in)
                2'b00: begin
                    if (count_sec == 3'd4) begin
                        n_state = s0;
                        change  = 2'b01;
                    end
                end
                2'b01: n_state = s2;
                2'b10: begin
                    n_state = s0;
                    output1 = 1'b1;
                end
                default: n_state = s1;
            endcase
        end
        s2: begin
            case (in.in)
                2'b00: begin
                    if (count_sec == 3'd4) begin
                        n_state = s0;
                        change  = 2'b10;
                    end
                end
                2'b01: begin
                    n_state = s0;
                    output1 = 1'b1;
                end
                2'b10: begin
                    n_state = s0;
                    output1 = 1'b1;
                    change  = 2'b01;
                end
                default: n_state = s2;
            endcase
        end
        default: n_state = s0;
    endcase

    // STEP 2: Update counters (mirrors second always@(posedge clk) block)
    if (in.rst) begin
        count_clk = 8'd0;
        count_sec = 3'd0;
    end else if (c_state != n_state) begin
        count_clk = 8'd0;
        count_sec = 3'd0;
    end else if (count_clk == 8'd255) begin
        count_clk = 8'd0;
        count_sec = (count_sec == 3'd4) ? 3'd4 : count_sec + 3'd1;
    end else begin
        count_clk = count_clk + 8'd1;
    end

    // STEP 3: Advance state (mirrors first always@(posedge clk) block)
    if (in.rst)
        c_state = 2'b00;
    else
        c_state = n_state;

    // STEP 4: Direct comparison — no prev delay needed
    if (output1 == out.out && change == out.change) begin
        pass_count++;
        `uvm_info(get_type_name(), $sformatf(
            "matched  expected out=%0d | dut out=%0d || expected change=%0d | dut change=%0d",
            output1, out.out, change, out.change), UVM_LOW)
    end else begin
        fail_count++;
        `uvm_info(get_type_name(), $sformatf(
            "mis-match expected out=%0d | dut out=%0d || expected change=%0d | dut change=%0d",
            output1, out.out, change, out.change), UVM_LOW)
    end

endtask

endclass