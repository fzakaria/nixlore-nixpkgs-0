From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: january 2026 releases
Date: Wed, 14 Jan 2026 21:21:30 +0000
Message-ID: <479908.c3751769102@nixpkgs.nixlore.dev>
In-Reply-To: <479908@nixpkgs.nixlore.dev>
References: <479908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479908#issuecomment-3751769102
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479908`
Commit: `80c5b9340b705fb7ba19dac275c3c6de51d652ca`

---
### `x86_64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- avdump3
- celeste64
- grayjay
- jetbrains.clion
- jetbrains.rider
- nexusmods-app-unfree
- osu-lazer
- pbm
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- python314Packages.pythonnet
- python314Packages.pythonnet.dist
- vintagestory
- xivlauncher

  :x: 11 packages failed to build:

- godot3-mono
- godot3-mono.dev
- godot3-mono.man
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.clr-loader
- python314Packages.clr-loader.dist

  :white_check_mark: 268 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- assetripper
- audiothekar
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia
- avalonia-ilspy
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- bs-manager
- btcpayserver
- btcpayserver-altcoins
- cavalier
- certdump
- changedetection-io
- changedetection-io.dist
- ciderpress2
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- dependency-track
- depotdownloader
- discordchatexporter-cli
- discordchatexporter-desktop
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore.man (dotnet-aspnetcore_8.man, dotnetCorePackages.aspnetcore_8_0.man, dotnetCorePackages.dotnet_8.aspnetcore.man)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.debug
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.debug
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
- duplicati
- eddie
- empire-compiler
- ersatztv
- eventstore
- everest
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- gh-gei
- git-credential-manager
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_5.godot-mono, godot_4-mono, godot_4_5-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_5.godot-mono.debug, godot_4-mono.debug, godot_4_5-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_5.godot-mono.man, godot_4-mono.man, godot_4_5-mono.man)
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- grooveauthor
- hedgemodmanager
- ilspycmd
- imewlconverter
- immichframe
- inklecate
- jackett
- jellyfin
- juniper
- kavita
- knossosnet
- kryptor
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- lumafly
- marksman
- mesen
- min-ed-launcher
- mqttmultimeter
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- naps2
- nbxplorer
- netcoredbg
- networkminer
- nexusmods-app
- obj2tiles
- olympus
- olympus-unwrapped
- omnisharp-roslyn
- opentabletdriver
- openutau
- pablodraw
- patchcil
- pinta
- pixieditor
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- ps3-disc-dumper
- pupdate
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- python314Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- qbittorrent-cli
- radarr
- readarr
- recyclarr
- renode
- renode-bin
- renode-unstable
- renode-unstable-bin
- retrospy
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- sbom-tool
- scarab
- seq-cli
- shoko
- skeditor
- slsk-batchdl
- slskd
- smtp4dev
- sonarr
- sourcegit
- space-station-14-launcher
- spotlight-downloader
- steam-lancache-prefill
- tagger
- technitium-dns-server
- technitium-dns-server-library
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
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
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.writers.simple.fsharpNoNugetDeps
- tkmm
- tone
- torrentstream
- tt-smi
- tt-smi.dist
- tt-system-tools
- undercut-f1
- upgrade-assistant
- v2rayn
- vrcadvert
- vrcx
- vscode-extensions.ms-azuretools.vscode-bicep
- wasabibackend
- wheelwizard
- whisparr
- windmill
- wiseunpacker
- yafc-ce

---

Error logs: `x86_64-linux`

godot3-mono
<pre>In file included from thirdparty/embree/kernels/bvh/../common/scene_curves.h:10,
                 from thirdparty/embree/kernels/bvh/../common/scene.h:14,
                 from thirdparty/embree/kernels/bvh/../common/alloc.h:8,
                 from thirdparty/embree/kernels/bvh/bvh_node_ref.h:7,
                 from thirdparty/embree/kernels/bvh/bvh_node_base.h:6,
                 from thirdparty/embree/kernels/bvh/bvh_node_aabb.h:6,
                 from thirdparty/embree/kernels/bvh/bvh.h:7,
                 from thirdparty/embree/kernels/bvh/bvh_builder_morton.cpp:4:
thirdparty/embree/kernels/bvh/../common/../subdiv/bezier_curve.h: In function ‘std::ostream&amp; embree::operator&lt;&lt;(std::ostream&amp;, const QuadraticBezierCurve&lt;V&gt;&amp;)’:
thirdparty/embree/kernels/bvh/../common/../subdiv/bezier_curve.h:138:56: error: ‘const struct embree::QuadraticBezierCurve&lt;V&gt;’ has no member named ‘u’ [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-body-Wtemplate-body8;;]
  138 |         return cout &lt;&lt; &quot;QuadraticBezierCurve ( (&quot; &lt;&lt; a.u.lower &lt;&lt; &quot;, &quot; &lt;&lt; a.u.upper &lt;&lt; &quot;), &quot; &lt;&lt; a.v0 &lt;&lt; &quot;, &quot; &lt;&lt; a.v1 &lt;&lt; &quot;, &quot; &lt;&lt; a.v2 &lt;&lt; &quot;)&quot;;
      |                                                        ^
thirdparty/embree/kernels/bvh/../common/../subdiv/bezier_curve.h:138:77: error: ‘const struct embree::QuadraticBezierCurve&lt;V&gt;’ has no member named ‘u’ [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-body-Wtemplate-body8;;]
  138 |         return cout &lt;&lt; &quot;QuadraticBezierCurve ( (&quot; &lt;&lt; a.u.lower &lt;&lt; &quot;, &quot; &lt;&lt; a.u.upper &lt;&lt; &quot;), &quot; &lt;&lt; a.v0 &lt;&lt; &quot;, &quot; &lt;&lt; a.v1 &lt;&lt; &quot;, &quot; &lt;&lt; a.v2 &lt;&lt; &quot;)&quot;;
      |                                                                             ^
scons: *** [thirdparty/embree/kernels/bvh/bvh_rotate.x11.opt.tools.x86_64.o] Error 1
scons: *** [thirdparty/embree/kernels/bvh/bvh_builder.x11.opt.tools.x86_64.o] Error 1
scons: *** [thirdparty/embree/kernels/bvh/bvh_builder_morton.x11.opt.tools.x86_64.o] Error 1
scons: building terminated because of errors.
[Time elapsed: 00:01:44.846]</pre>

python313Packages.clr-loader
<pre>/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=702 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff6344fe0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff664ed40&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============ 1 failed, 2 passed, 3 skipped, 4 deselected in 12.17s =============</pre>

python313Packages.reflex
<pre>tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:384: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1910: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_expire_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 51ad2918-d...
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 4507e799-0...
=== 2 failed, 3502 passed, 17 skipped, 31 deselected, 75 warnings in 53.86s ====</pre>

python314Packages.clr-loader
<pre>
obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=694 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff55ede90&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff57a07d0&gt;: it&#x27;s not the same object as test_common.example_netstandard
E       when serializing dict item &#x27;_fixture_function&#x27;
E       when serializing _pytest.fixtures.FixtureFunctionDefinition state
E       when serializing _pytest.fixtures.FixtureFunctionDefinition object
E       when serializing tuple item 0
E       when serializing dict item &#x27;_args&#x27;
E       when serializing multiprocessing.context.SpawnProcess state
E       when serializing multiprocessing.context.SpawnProcess object

/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 9.81s =============</pre>
