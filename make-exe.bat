# XY频道演示 - Windows单文件打包脚本
# 在Windows上运行此脚本生成单文件EXE
#
# 使用方法：
# 1. 将 xy-channel-presentation-standalone.html 复制到Windows
# 2. 在PowerShell中运行此脚本
# 3. 生成 XY频道演示.exe

Add-Type -OutputAssemblyType ConsoleApplication -OutputAssemblyName "XY频道演示" -TypeDefinition @"
using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Threading;

public class Program {
    public static void Main() {
        var temp = Path.Combine(Path.GetTempPath(), "xy-channel-ppt");
        Directory.CreateDirectory(temp);
        var htmlPath = Path.Combine(temp, "index.html");

        using (var stream = Assembly.GetExecutingAssembly().GetManifestResourceStream("index.html"))
        using (var file = File.Create(htmlPath)) {
            stream.CopyTo(file);
        }

        Process.Start(new ProcessStartInfo(htmlPath) { UseShellExecute = true });
        Thread.Sleep(2000);
    }
}
"@
