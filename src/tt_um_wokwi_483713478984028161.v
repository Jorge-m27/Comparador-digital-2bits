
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

    // Entradas del comparador
    // Primer numero: A y B
    // Segundo numero: C y D

    wire A = ui_in[3];
    wire B = ui_in[2];
    wire C = ui_in[1];
    wire D = ui_in[0];

    // Comparacion de numeros binarios de 2 bits
    wire mayor = ({A,B} > {C,D});
    wire igual = ({A,B} == {C,D});
    wire menor = ({A,B} < {C,D});

    // Salidas
    assign uo_out[0] = mayor; // S
    assign uo_out[1] = igual; // Cout
    assign uo_out[2] = menor; // Y0

    // Salidas restantes apagadas
    assign uo_out[7:3] = 5'b00000;

    // Pines no utilizados
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

endmodule

`default_nettype wire
