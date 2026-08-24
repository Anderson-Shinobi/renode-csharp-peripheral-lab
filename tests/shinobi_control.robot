*** Settings ***
Library    RenodeLibrary

*** Test Cases ***
Shinobi Control Peripheral Should Validate MMIO Semantics
    Execute Command    mach create "shinobi-lab"

    Execute Command    i @/home/anderson/renode-shinobi-lab/models/ShinobiControlPeripheral.cs

    Execute Command    machine LoadPlatformDescription @/home/anderson/renode-shinobi-lab/platforms/shinobi_control.repl

    ${control_reset}=    Execute Command    sysbus ReadDoubleWord 0x40000000
    ${status_reset}=     Execute Command    sysbus ReadDoubleWord 0x40000004
    ${data_reset}=       Execute Command    sysbus ReadDoubleWord 0x40000008

    Should Be Equal As Integers    ${control_reset}    0x00000000
    Should Be Equal As Integers    ${status_reset}     0x00000000
    Should Be Equal As Integers    ${data_reset}       0x00000000

    Execute Command    sysbus WriteDoubleWord 0x40000000 0x00000001

    ${control_enabled}=    Execute Command    sysbus ReadDoubleWord 0x40000000
    ${status_enabled}=     Execute Command    sysbus ReadDoubleWord 0x40000004

    Should Be Equal As Integers    ${control_enabled}    0x00000001
    Should Be Equal As Integers    ${status_enabled}     0x00000001

    Execute Command    sysbus WriteDoubleWord 0x40000008 0x12345678

    ${data_value}=    Execute Command    sysbus ReadDoubleWord 0x40000008

    Should Be Equal As Integers    ${data_value}    0x12345678

    Execute Command    sysbus WriteDoubleWord 0x40000000 0x00000000

    ${control_disabled}=    Execute Command    sysbus ReadDoubleWord 0x40000000
    ${status_disabled}=     Execute Command    sysbus ReadDoubleWord 0x40000004

    Should Be Equal As Integers    ${control_disabled}    0x00000000
    Should Be Equal As Integers    ${status_disabled}     0x00000000
