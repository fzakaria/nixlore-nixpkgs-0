From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: november 2026 releases
Date: Tue, 17 Nov 2026 12:39:07 +0000
Message-ID: <586420.c6948278544@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420#issuecomment-6948278544
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586420`
Commit: `dd5eac284da32fabc04e4865fd6c753c32fb2460`

---
### `aarch64-darwin`

  ⏩ 9 packages marked as broken and skipped:

- dotnet-sdk_6
- dotnet-sdk_7
- dotnetCorePackages.sdk_6_0-bin
- dotnetCorePackages.sdk_6_0_1xx-bin
- dotnetCorePackages.sdk_6_0_4xx-bin
- dotnetCorePackages.sdk_7_0-bin
- dotnetCorePackages.sdk_7_0_1xx-bin
- dotnetCorePackages.sdk_7_0_3xx-bin
- dotnetCorePackages.sdk_7_0_4xx-bin

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 10 packages failed to build:

- bicep
- bicep-lsp
- crossmacro
- discordchatexporter-desktop
- downkyicore
- openutau
- python313Packages.clr-loader
- python313Packages.pythonnet
- radarr
- vscode-extensions.ms-azuretools.vscode-bicep

  ✅ 226 packages built:

- asn1scc
- apps2samsung
- assetripper
- archisteamfarm
- azure-artifacts-credprovider
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- bililiverecorder
- binary-object-scanner
- azure-functions-core-tools
- blendfarm
- boogie (dotnetPackages.Boogie)
- btcpayserver
- ciderpress2
- btcpayserver-altcoins
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- bms-to-osu
- cleanuparr
- dependency-track
- discordchatexporter-cli
- dafny
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- depotdownloader
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-DotNet-ILCompiler
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.vmr
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_4xx-bin)
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sigtool
- dotnetCorePackages.sdk_9_0_1xx-bin
- dotnetCorePackages.sdk_8_0_1xx-bin
- empire-compiler
- fable
- famistudio
- fantomas
- formula
- fracjson
- ersatztv
- fsharplint
- garnet
- gh-gei
- duplicati
- git-credential-manager
- fsautocomplete
- github-runner
- godot-mono (godotPackages_4.godot-mono, godotPackages.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- helion
- ilspycmd
- imewlconverter
- immichframe
- inklecate
- jackett
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- juniper
- knossosnet
- jellyfin
- liborbispkg-pkgtool
- lidarr
- luarenamer
- lubelogger
- lumafly
- libation
- jj-pre-push
- marksman
- mesen
- msbuild-structured-log-viewer
- n-m3u8dl-re
- nbxplorer
- msbuild
- msgraph-cli
- obj2tiles
- officecli
- netcoredbg
- omnisharp-roslyn
- patchcil
- pinta
- prowlarr
- ps2patchelf
- quiver-launcher (quiver-launcher-unwrapped)
- pre-commit
- recyclarr
- roslyn
- rockstarlang
- roslyn-ls
- nixpkgs-manual
- rzls
- seq-cli
- ryubing
- sbom-tool
- shoko
- skeditor
- slsk-batchdl
- sockseek
- smtp4dev
- sourcegit
- sonarr
- spotlight-downloader
- steam-lancache-prefill
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.use-dotnet-from-env.without-fallback
- tkmm
- torrentstream
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- undertalemodcli
- upgrade-assistant
- tshock
- tone
- vrcadvert
- whisparr (whisparr_2)
- wiseunpacker
- yafc-ce
- whisparr_3

---

Error logs: `aarch64-darwin`

bicep
<pre>Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
dyld[18887] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Referenced from : error : &lt;CC9A6E65-3A1E-32B0-A771-538363FEE3F5&gt; /nix/store/c4ikbrrz627r5p7xfi3qaz3q8bdc9jg7-Grpc.Tools-2.83.0/share/nuget/packages/grpc.tools/2.83.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Bicep.IO -&gt; /nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.IO/bin/Release/net10.0/osx-arm64/Azure.Bicep.IO.dll
  Bicep.Core -&gt; /nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.Core/bin/Release/net10.0/osx-arm64/Azure.Bicep.Core.dll
  Bicep.Decompiler -&gt; /nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.Decompiler/bin/Release/net10.0/osx-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

dyld[18887] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Referenced from : error : &lt;CC9A6E65-3A1E-32B0-A771-538363FEE3F5&gt; /nix/store/c4ikbrrz627r5p7xfi3qaz3q8bdc9jg7-Grpc.Tools-2.83.0/share/nuget/packages/grpc.tools/2.83.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-45352-1321289821/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:33.66</pre>

bicep-lsp
<pre>  Bicep.Core -&gt; /nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Core/bin/Release/net8.0/osx-arm64/Azure.Bicep.Core.dll
/nix/var/nix/builds/nix-45352-1321300626/nuget.DVJvRR/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-45352-1321300626/nuget.DVJvRR/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
  Bicep.Decompiler -&gt; /nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Decompiler/bin/Release/net8.0/osx-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

/nix/var/nix/builds/nix-45352-1321300626/nuget.DVJvRR/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.IO&#x27;. [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-45352-1321300626/nuget.DVJvRR/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-45352-1321300626/nuget.DVJvRR/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Core&#x27;. [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-45352-1321300626/nuget.DVJvRR/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-45352-1321300626/nuget.DVJvRR/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-45352-1321300626/nuget.DVJvRR/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
dyld[12991] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Referenced from : error : &lt;0F11E6CA-E6FF-37EA-BB15-B01B2A7213FE&gt; /nix/store/s5m5p4sh3z83806p9r006bvhx7qqdhf1-Grpc.Tools-2.69.0/share/nuget/packages/grpc.tools/2.69.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-45352-1321300626/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
    6 Warning(s)
    3 Error(s)

Time Elapsed 00:00:54.23</pre>

crossmacro
<pre>

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.Platform.MacOS/CrossMacro.Platform.MacOS.csproj (in 156 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.Platform.Abstractions/CrossMacro.Platform.Abstractions.csproj (in 156 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.Core/CrossMacro.Core.csproj (in 155 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.Daemon.Contracts/CrossMacro.Daemon.Contracts.csproj (in 156 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.Application/CrossMacro.Application.csproj (in 156 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.Infrastructure/CrossMacro.Infrastructure.csproj (in 156 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.UI/CrossMacro.UI.csproj (in 177 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.Mcp/CrossMacro.Mcp.csproj (in 158 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.Cli/CrossMacro.Cli.csproj (in 156 ms).
  Restored /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.UI.Hosting/CrossMacro.UI.Hosting.csproj (in 179 ms).
/nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.UI.MacOS/CrossMacro.UI.MacOS.csproj : error NU1101: Unable to find package Avalonia.Native. No packages exist with this id in source(s): /nix/store/a0s33bmdv03sfa0wz0wvy970z2divm4g-dotnet-sdk-10.0.404/share/dotnet/library-packs, _nix
  Failed to restore /nix/var/nix/builds/nix-45352-1321259166/source/src/CrossMacro.UI.MacOS/CrossMacro.UI.MacOS.csproj (in 29 ms).</pre>

discordchatexporter-desktop
<pre>/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]

Build FAILED.

/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: The &quot;BundleTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-45352-1321259165/nuget.WX6NGw/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-45352-1321259165/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:05.16</pre>

downkyicore
<pre>  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-45352-1321281558/source/DownKyi.Core/DownKyi.Core.csproj (in 225 ms).
  Restored /nix/var/nix/builds/nix-45352-1321281558/source/DownKyi/DownKyi.csproj (in 255 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
dyld[46565] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-45352-1321281558/source/DownKyi.Core/DownKyi.Core.csproj]
  Referenced from : error : &lt;EE6F0047-CEB9-3B44-BA91-DB7136E57E86&gt; /nix/store/3cg6qajbfkf0jmcxjxmm83w1g8w6v6fi-Grpc.Tools-2.82.0/share/nuget/packages/grpc.tools/2.82.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-45352-1321281558/source/DownKyi.Core/DownKyi.Core.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-45352-1321281558/source/DownKyi.Core/DownKyi.Core.csproj]

Build FAILED.

dyld[46565] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-45352-1321281558/source/DownKyi.Core/DownKyi.Core.csproj]
  Referenced from : error : &lt;EE6F0047-CEB9-3B44-BA91-DB7136E57E86&gt; /nix/store/3cg6qajbfkf0jmcxjxmm83w1g8w6v6fi-Grpc.Tools-2.82.0/share/nuget/packages/grpc.tools/2.82.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-45352-1321281558/source/DownKyi.Core/DownKyi.Core.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-45352-1321281558/source/DownKyi.Core/DownKyi.Core.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:01.96</pre>

openutau
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configureNuget
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configureNuget&quot; }
The template &quot;NuGet Config&quot; was created successfully.

Processing post-creation actions...

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
/nix/var/nix/builds/nix-45352-1321259251/source/OpenUtau.Plugin.Builtin/OpenUtau.Plugin.Builtin.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/a0s33bmdv03sfa0wz0wvy970z2divm4g-dotnet-sdk-10.0.404/share/dotnet/library-packs, _nix [/nix/var/nix/builds/nix-45352-1321259251/source/OpenUtau/OpenUtau.csproj]
  Failed to restore /nix/var/nix/builds/nix-45352-1321259251/source/OpenUtau.Plugin.Builtin/OpenUtau.Plugin.Builtin.csproj (in 200 ms).
/nix/var/nix/builds/nix-45352-1321259251/source/OpenUtau/OpenUtau.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/a0s33bmdv03sfa0wz0wvy970z2divm4g-dotnet-sdk-10.0.404/share/dotnet/library-packs, _nix
  Failed to restore /nix/var/nix/builds/nix-45352-1321259251/source/OpenUtau/OpenUtau.csproj (in 114 ms).
/nix/var/nix/builds/nix-45352-1321259251/source/OpenUtau.Core/OpenUtau.Core.csproj : error NU1101: Unable to find package Microsoft.ML.OnnxRuntime. No packages exist with this id in source(s): /nix/store/a0s33bmdv03sfa0wz0wvy970z2divm4g-dotnet-sdk-10.0.404/share/dotnet/library-packs, _nix [/nix/var/nix/builds/nix-45352-1321259251/source/OpenUtau/OpenUtau.csproj]
  Failed to restore /nix/var/nix/builds/nix-45352-1321259251/source/OpenUtau.Core/OpenUtau.Core.csproj (in 17 ms).</pre>

python313Packages.clr-loader
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/h80j6d5pbs22rqc3ndmlzqsq8ldaf021-clr_loader-0.3.1.tar.gz
source root is clr_loader-0.3.1
setting SOURCE_DATE_EPOCH to timestamp 1776534490 of file &quot;clr_loader-0.3.1/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-clr-loader-0.3.1: ERROR: pattern net8.0\;netstandard2.0 doesn&#x27;t match anything in file &#x27;example/example.csproj&#x27;</pre>

radarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 230 KiB 420 modules
webpack 5.105.2 compiled successfully in 23461 ms
✨  Done in 28.49s.
Finished dotnetBuildHook
buildPhase completed in 1 minutes 17 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/var/nix/builds/nix-45352-1321327096/source-patched/_tests/net8.0/osx-arm64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
VSTest version 17.11.2 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.
VSTEST_ARTIFACTS_DIRECTORY environment variable was not found, falling back to a user-private temporary directory. This is most likely caused by an outdated Microsoft.NET.Test.Sdk package reference in the test project.</pre>
