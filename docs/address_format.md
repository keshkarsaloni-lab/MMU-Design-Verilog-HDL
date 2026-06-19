# MMU Address Format

## Virtual Address

16-bit Virtual Address

15                           8 7                           0
+-----------------------------+-----------------------------+
|      Virtual Page Number    |         Page Offset         |
+-----------------------------+-----------------------------+

VPN Width = 8 bits

Offset Width = 8 bits

Page Size = 256 Bytes

## Physical Address

15                           8 7                           0
+-----------------------------+-----------------------------+
|      Physical Frame No      |         Page Offset         |
+-----------------------------+-----------------------------+

PFN Width = 8 bits