//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : circuit_ffs
// Autor       : Beldiman Raul
// Data        : Mar. 15, 2025
//
//------------------------------------------------------------------------------

module semafor(
    input clk,
    input rst,
    input buton,
    output reg rosu_masini, 
    output reg galben_masini,
    output reg verde_masini, 
    output reg rosu_pietoni, 
    output reg verde_pietoni 
);

    reg [7:0] timer;
    reg apasat;

    localparam  = timp_verde = 60;
    localparam timp_galben = 5;
    localparam timp_rosu = 30;

    localparam starev = 2'b00;
    localparam stareg = 2'b01;
    localparam starer = 2'b10;

    reg [1:0] stare_actuala;

    initial begin
    stare_actuala = starev;
    verde_masini = 1;
    rosu_pietoni = 1;
    timer = timp_verde;
    apasat = 0;
    end

    always @(posedge clk or negedge rst) begin

     if(~rst) begin
      
stare_actuala <= starev;
verde_masini <= 1;
galben_masini <= 0;
rosu_masini <= 0;
rosu_pietoni <= 1;
verde_pietoni <= 0;
timer <= timp_verde;
apasat <= 0;
end else begin
timer <= timer - 1;

if(buton && rosu_pietoni && ~apasat) begin
apasat <= 1; end

case(stare_actuala)
starev: begin 
  if((timer == 0) || (apasat & timer <= timp_verde-60)) begin 
    stare_actuala <= stareg;
    verde_masini <= 0;
    galben_masini <= 1;
    timer <= timp_galben;
     end    
 end
                
stareg: begin
 if(timer == 0) begin
stare_actuala <= starer;
galben_masini <= 0;
rosu_masini <= 1;
verde_pietoni <= 1;
rosu_pietoni <= 0;
timer <= timp_rosu;
 end
end

starer: begin
if(timer == 0) begin 
stare_actuala <= starev;
rosu_masini <= 0;
verde_masini <= 1;
verde_pietoni <= 0;
rosu_pietoni <= 1;
timer <= timp_verde;
apasat <= 0;
 end
end
endcase

end


end

endmodule
