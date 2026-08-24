//
// Authorial Renode peripheral model for Qubika Hardware Simulation Lab.
//

using Antmicro.Renode.Core;
using Antmicro.Renode.Core.Structure.Registers;

namespace Antmicro.Renode.Peripherals
{
    public class ShinobiControlPeripheral : BasicDoubleWordPeripheral, IKnownSize
    {
        public ShinobiControlPeripheral(Machine machine) : base(machine)
        {
            Registers.Control.Define(this)
                .WithFlag(
                    0,
                    out enable,
                    FieldMode.Read | FieldMode.Write,
                    name: "ENABLE",
                    writeCallback: (_, value) =>
                    {
                        ready.Value = value;
                    })
                .WithReservedBits(1, 31);

            Registers.Status.Define(this)
                .WithFlag(
                    0,
                    out ready,
                    FieldMode.Read,
                    name: "READY")
                .WithReservedBits(1, 31);

            Registers.Data.Define(this)
                .WithValueField(
                    0,
                    32,
                    out data,
                    FieldMode.Read | FieldMode.Write,
                    name: "DATA");
        }

        public long Size => 0x100;

        private IFlagRegisterField enable;
        private IFlagRegisterField ready;
        private IValueRegisterField data;

        private enum Registers : long
        {
            Control = 0x00,
            Status = 0x04,
            Data = 0x08,
        }
    }
}
