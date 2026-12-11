using System;
using System.Globalization;
using System.Threading;
using System.Windows.Forms;

namespace BK7231Flasher
{
    static class Program
    {
        /// <summary>
        /// The main entry point for the application.
        /// </summary>
        [STAThread]
        static void Main(string[] args)
        {
            Thread.CurrentThread.CurrentCulture = CultureInfo.InvariantCulture;
            Thread.CurrentThread.CurrentUICulture = CultureInfo.InvariantCulture;

            // Dependencies are resolved via BK7231Flasher.deps.json (generated at build time);
            // .NET has no binding redirects. Do not load assemblies from raw bytes here:
            // Assembly.Load(byte[]) is a classic malware-loader pattern and triggers AV/AMSI.

            // If command-line arguments are provided, run in CLI mode
            if (CommandLineRunner.ShouldRunCli(args))
            {
                CommandLineRunner.Run(args);
                return;
            }

            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            Application.Run(new FormMain());
        }
    }
}
