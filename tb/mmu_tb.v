`timescale 1ns/1ps

module mmu_tb;

reg         enable;
reg [15:0]  virtual_addr;
reg         access_type;

wire [15:0] physical_addr;
wire        valid_translation;
wire        page_fault;
wire        protection_fault;

mmu uut (
    .enable(enable),
    .virtual_addr(virtual_addr),
    .access_type(access_type),
    .physical_addr(physical_addr),
    .valid_translation(valid_translation),
    .page_fault(page_fault),
    .protection_fault(protection_fault)
);

initial begin
    $dumpfile("mmu_waveform.vcd");
    $dumpvars(0, mmu_tb);
end

initial begin

    $monitor(
        "Time=%0t | VA=%h | Access=%b | PA=%h | Valid=%b | PageFault=%b | ProtectionFault=%b",
        $time,
        virtual_addr,
        access_type,
        physical_addr,
        valid_translation,
        page_fault,
        protection_fault
    );

end

initial begin

    enable = 1'b1;

    virtual_addr = 16'h0034; access_type = 1'b0; #10;
    virtual_addr = 16'h0044; access_type = 1'b1; #10;
    virtual_addr = 16'h0134; access_type = 1'b0; #10;
    virtual_addr = 16'h0144; access_type = 1'b1; #10;
    virtual_addr = 16'h0234; access_type = 1'b1; #10;
    virtual_addr = 16'h0334; access_type = 1'b0; #10;
    virtual_addr = 16'h0A34; access_type = 1'b0; #10;

    $finish;

end

endmodule