Set sh = CreateObject("WScript.Shell")
sh.CurrentDirectory = "C:\Program Files\FlyFrogLLC\Happ\core"
sh.Run """C:\Program Files\FlyFrogLLC\Happ\core\xray.exe"" run -c ""D:\ali\study\tskg\vless-local\xray-config.json""", 0, False
