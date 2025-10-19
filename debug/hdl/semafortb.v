//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : circuit_ffs
// Autor       : Beldiman Raul
// Data        : Mar. 15, 2025
//
//------------------------------------------------------------------------------



module semafortb;

reg clk;
reg rst;
reg buton;
wire rosu_masini;
wire verde_masini;
wire galben_masini;
wire rosu_pietoni;
wire verde_pietoni;


semafor test(
    .clk(clk),
    .rst(rst),
    .buton(buton),
    .rosu_masini(rosu_masini),
    .galben_masini(galben_masini),
    .verde_masini(verde_masini),
    .rosu_pietoni(rosu_pietoni),
    .verde_pietoni(verde_pietoni)
);


initial begin 
    clk=0;
    forever #5 clk=~clk; 
    
end


    initial begin
            
        rst = 1; #2 rst = 0; #2 rst = 1;

        // Așteptăm să înceapă pe verde pentru mașini
        #5;

        // [T2] Apăsare când e verde la mașini
        
        #60;  // Așteptăm minim 60s de verde
        buton = 1; #2 buton = 0;
      

        // Așteptăm tranziția către galben → roșu → verde pietoni
        #10; 
        #30;

        // [T1] Apăsare când e verde la pietoni
       
        buton = 1; #2 buton = 0;

        #10;

        // [T4] Apăsare la roșu mașini (verde pietoni) - ignorat
      
        buton = 1; #2 buton = 0;

        #30;  // Așteptăm finalul fazei pietonilor

        // [T3] Apăsări multiple în timpul verde mașini
     
        #60; // Așteptăm din nou verde la mașini
        buton = 1; #2 buton = 0;
        #5;
        buton = 1; #2 buton = 0;
        #10;
        buton = 1; #2 buton = 0;
       

        #50; // Așteptăm comutarea

        // [T5] Fără apăsare → semaforul rămâne verde pentru mașini
        
        #100;
    

       
    
        
    end

endmodule