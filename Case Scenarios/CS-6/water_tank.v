module water_tank(
    input clk, rst, low_level, high_level,
    output reg pump
);
    parameter IDLE    = 1'b0;
    parameter FILLING = 1'b1;

    reg state, next_state;

    // State register
    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case(state)

            IDLE: begin
                if (low_level)
                    next_state = FILLING;
                else
                    next_state = IDLE;
            end

            FILLING: begin
                if (high_level)
                    next_state = IDLE;
                else
                    next_state = FILLING;
            end

            default:
                next_state = IDLE;

        endcase
    end

    // Moore output logic
    always @(*) begin
        case(state)

            IDLE:       pump = 1'b0;
            FILLING: pump = 1'b1;

            default: pump = 1'b0;

        endcase
    end

endmodule
