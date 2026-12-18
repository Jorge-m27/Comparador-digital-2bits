`default_nettype none

module tt_um_wokwi_483713478984028161 (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire ena,
    input  wire clk,
    input  wire rst_n
);

    // Entradas del comparador:
    // A y B forman el primer numero; C y D forman el segundo.
    wire [1:0] numero_A = {ui_in[3], ui_in[2]};
    wire [1:0] numero_B = {ui_in[1], ui_in[0]};

    // Salidas: S = A mayor que B; Cout = A igual a B;
    // Y0 = A menor que B.
    assign uo_out[0] = (numero_A > numero_B);
    assign uo_out[1] = (numero_A == numero_B);
    assign uo_out[2] = (numero_A < numero_B);
    assign uo_out[7:3] = 5'b00000;

    // Pines bidireccionales no utilizados.
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

endmodule

`default_nettype wire
