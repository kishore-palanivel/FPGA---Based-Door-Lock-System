`timescale 1ns / 1ps

module doorlock_servo(
    input clk,
    input reset,
    input [3:0] digit,
    input enter,
    input admin_mode,
    input admin_reset,

    output reg door_open,
    output reg system_lock,
    output reg [3:0] count_led,
    output reg servo
);

// PASSWORD
reg [15:0] password = 16'h1234;
reg [15:0] entered_pass;

// VARIABLES
reg [1:0] count;
reg [2:0] wrong_attempts;
reg enter_prev;

// PWM (for SERVO)
reg [20:0] pwm_counter = 0;
reg [20:0] pwm_width;

// TIMER (AUTO CLOSE)
reg [31:0] timer;
reg timer_active;

// ================= PWM GENERATION =================
always @(posedge clk)
begin
    pwm_counter <= pwm_counter + 1;

    if(pwm_counter < pwm_width)
        servo <= 1;
    else
        servo <= 0;

    if(pwm_counter >= 21'd2000000)   // 20ms (for 100MHz)
        pwm_counter <= 0;
end

// ================= MAIN LOGIC =================
always @(posedge clk)
begin
    enter_prev <= enter;

    // RESET ? FULL RESET
    if(reset)
    begin
        count <= 0;
        entered_pass <= 0;
        wrong_attempts <= 0;
        door_open <= 0;
        system_lock <= 0;
        count_led <= 0;

        pwm_width <= 21'd100000;   // LOCK
        timer_active <= 0;
        timer <= 0;
    end

    // ? ADMIN RESET ? ONLY UNLOCK SYSTEM
    else if(admin_reset)
    begin
        wrong_attempts <= 0;
        system_lock <= 0;
    end

    // ENTER BUTTON EDGE DETECT
    else if((enter_prev == 0) && (enter == 1) && !system_lock)
    begin
        entered_pass <= {entered_pass[11:0], digit};
        count <= count + 1;

        case(count)
            0: count_led <= 4'b0001;
            1: count_led <= 4'b0011;
            2: count_led <= 4'b0111;
            3: count_led <= 4'b1111;
        endcase

        // AFTER 4 DIGITS
        if(count == 3)
        begin
            if(admin_mode)
            begin
                password <= {entered_pass[11:0], digit};
            end
            else
            begin
                if(password == {entered_pass[11:0], digit})
                begin
                    door_open <= 1;
                    wrong_attempts <= 0;

                    pwm_width <= 21'd200000; // OPEN

                    timer_active <= 1;
                    timer <= 0;
                end
                else
                begin
                    wrong_attempts <= wrong_attempts + 1;
                    pwm_width <= 21'd100000; // LOCK

                    if(wrong_attempts == 2)
                        system_lock <= 1;
                end
            end

            count <= 0;
            entered_pass <= 0;
            count_led <= 0;
        end
    end

    // ================= AUTO LOCK =================
    if(timer_active)
    begin
        timer <= timer + 1;

        if(timer >= 32'd500000000)  // 5 sec
        begin
            door_open <= 0;
            pwm_width <= 21'd100000; // LOCK
            timer_active <= 0;
        end
    end

end

endmodule