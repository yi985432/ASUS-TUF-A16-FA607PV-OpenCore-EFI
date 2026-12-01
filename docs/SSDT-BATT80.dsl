DefinitionBlock ("", "SSDT", 2, "TUFBTP", "BATT80", 0x00000001)
{
    // ASUS TUF A16 (FA607PV) 电池充电上限 = 80%
    //
    // 标准 ACPI 的 _BTP 在本机被 EC 忽略（实测无效）。ASUS 自己的实现是：
    //   \_SB.ATKD.DSTS 分支 0x00120057 (RSOC) -> SRSC(v) -> SECC(0x0C, v)
    //   SECC(0x0C, v) 即 EC 命令 0x0C，参数为充电阈值百分比。
    // 另外把阈值镜像到 EC RAM offset 0xFE (BH30)，_BST 据此置 state bit3
    // （"AC present, charging stopped"）。

    External (_SB_.PCI0.SBRG.BAT0, DeviceObj)
    External (_SB_.PCI0.SBRG.BH30, FieldUnitObj)
    External (_SB_.PCI0.SBRG.SECC, MethodObj)

    Scope (\_SB.PCI0.SBRG.BAT0)
    {
        Method (_INI, 0, NotSerialized)
        {
            SECC (0x0C, 0x50)
            BH30 = 0x50
        }
    }
}
