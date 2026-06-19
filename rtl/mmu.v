module mmu(
    input wire        enable,
    input wire [15:0] virtual_addr,
    input wire        access_type,   // 0 = Read, 1 = Write

    output reg [15:0] physical_addr,
    output reg        valid_translation,
    output reg        page_fault,
    output reg        protection_fault
);

    // Address fields
    wire [7:0] vpn;
    wire [7:0] offset;

    assign vpn    = virtual_addr[15:8];
    assign offset = virtual_addr[7:0];

    // Page table storage
    reg [7:0] page_table_pfn [0:3];
    reg       page_table_valid [0:3];
    reg       page_table_write [0:3];

    // Page table initialization
    initial begin

        // VPN 0 -> PFN 10
        page_table_pfn[0]   = 8'd10;
        page_table_valid[0] = 1'b1;
        page_table_write[0] = 1'b1;

        // VPN 1 -> PFN 20
        page_table_pfn[1]   = 8'd20;
        page_table_valid[1] = 1'b1;
        page_table_write[1] = 1'b0;

        // VPN 2 -> PFN 30
        page_table_pfn[2]   = 8'd30;
        page_table_valid[2] = 1'b1;
        page_table_write[2] = 1'b1;

        // VPN 3 -> PFN 40
        page_table_pfn[3]   = 8'd40;
        page_table_valid[3] = 1'b0;
        page_table_write[3] = 1'b0;

    end

    // MMU Translation Logic
    always @(*) begin

        // Default outputs
        physical_addr     = 16'd0;
        valid_translation = 1'b0;
        page_fault        = 1'b0;
        protection_fault  = 1'b0;

        if (enable) begin

            // Check page table range
            if (vpn < 4) begin

                // Check valid bit
                if (page_table_valid[vpn]) begin

                    // READ ACCESS
                    if (access_type == 1'b0) begin

                        physical_addr = {
                            page_table_pfn[vpn],
                            offset
                        };

                        valid_translation = 1'b1;

                    end

                    // WRITE ACCESS
                    else begin

                        if (page_table_write[vpn]) begin

                            physical_addr = {
                                page_table_pfn[vpn],
                                offset
                            };

                            valid_translation = 1'b1;

                        end
                        else begin

                            protection_fault = 1'b1;

                        end

                    end

                end
                else begin

                    page_fault = 1'b1;

                end

            end
            else begin

                page_fault = 1'b1;

            end

        end

    end

endmodule