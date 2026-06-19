# MMU Page Table Design

| VPN | PFN | Valid | Write |
|------|------|------|------|
| 0 | 10 | 1 | 1 |
| 1 | 20 | 1 | 0 |
| 2 | 30 | 1 | 1 |
| 3 | 40 | 0 | 0 |

## Valid Bit

1 = Page Present

0 = Page Fault

## Write Permission

1 = Write Allowed

0 = Protection Fault on Write