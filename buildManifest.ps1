$version = "1.2.8"
$files = Get-ChildItem -Recurse -File ".\VoidMod"
$entries = $files | ForEach-Object {
    $hash = (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower()
    $rel  = $_.FullName.Replace($PWD.Path + "\VoidMod\", "").Replace("\", "/")
    $fileName = $_.Name


    @{
        path     = $rel
        url      = "https://github.com/VoidDevel0per/VoidMod/releases/download/$version/$fileName"
        sha256   = $hash
        required = $true
    }
}

$dependencies = @(
    @{
        name = "BepInEx"
        minVersion = "5.4.23.5"
        pluginPath = "BepInEx/core/BepInEx.dll"
        required = $true
    },
    @{
        name = "CUCoreLib"
        minVersion = "1.1.0"
        pluginGUID = "net.cucorelib"
        pluginPath = "BepInEx/plugins/CUCoreLib.dll"
        required = $true
    },
    @{
        name = "CasualtiesMP"
        minVersion = "5.5.5"
        pluginGUID = "CasualtiesMP"
        pluginPath = "BepInEx/plugins/Together/CasusltiesMP.dll"
    }
)

$manifest = @{
    version   = $version
    changelog = @(
    "Updated VoidMod to function without CasualtiesMP needing to be installed."
    "Made minor tweaks to AEGIS-9"
    )
    dependencies = $dependencies
    files = $entries
}

$manifest | ConvertTo-Json -Depth 5 | Out-File manifest.json -Encoding UTF8