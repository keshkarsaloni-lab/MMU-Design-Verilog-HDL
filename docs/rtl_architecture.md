MMU RTL Architecture

Overview

The Memory Management Unit (MMU) translates virtual addresses into physical addresses using a page table. It also provides memory protection through valid-bit checking and write-permission checking.

RTL Architecture

                Virtual Address
                        |
                        v
                VPN Extraction
                        |
                        v
                Page Table Lookup
                        |
          +-------------+-------------+
          |                           |
          v                           v
    Valid Bit Check          Permission Check
          |                           |
          +-------------+-------------+
                        |
                        v
              Address Translation
                        |
                        v
                Physical Address

Fault Outputs:
- Page Fault
- Protection Fault

Functional Blocks

VPN Extraction

Extracts the Virtual Page Number (VPN) from the upper 8 bits of the virtual address.

Offset Extraction

Extracts the page offset from the lower 8 bits of the virtual address.

Page Table Lookup

Uses the VPN as an index to obtain:

- Physical Frame Number (PFN)
- Valid Bit
- Write Permission Bit

Valid Bit Check

Determines whether the page is present in memory.

Permission Check

Checks whether write access is allowed for the selected page.

Address Translation

Generates the physical address:

Physical Address = {PFN, Offset}

Fault Generation

Produces:

- Page Fault for invalid pages
- Protection Fault for unauthorized writes

Inputs

Signal| Width| Description
enable| 1| MMU enable signal
virtual_addr| 16| Virtual address
access_type| 1| 0 = Read, 1 = Write

Outputs

Signal| Width| Description
physical_addr| 16| Physical address
valid_translation| 1| Translation success
page_fault| 1| Invalid page detected
protection_fault| 1| Write permission violation