MMU Simulation Report

Test Cases

Test Case| Expected Result| Status
VPN 0 Read| Successful Translation| PASS
VPN 0 Write| Successful Translation| PASS
VPN 1 Read| Successful Translation| PASS
VPN 1 Write| Protection Fault| PASS
VPN 2 Write| Successful Translation| PASS
VPN 3 Read| Page Fault| PASS
VPN 10 Read| Page Fault| PASS

Verification Summary

The simulation verified:

- Virtual Address Translation
- Physical Address Generation
- Valid Bit Checking
- Page Fault Detection
- Write Permission Checking
- Protection Fault Detection

Waveform Verification

The waveform confirms:

- Correct VPN extraction
- Correct PFN mapping
- Successful address translation
- Page fault generation for invalid pages
- Protection fault generation for unauthorized writes

Conclusion

All planned MMU functionality was verified successfully through simulation and waveform analysis.