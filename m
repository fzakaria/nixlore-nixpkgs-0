From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}: 8 -> 10
Date: Wed, 09 Dec 2026 01:37:04 +0000
Message-ID: <599548.c7537231606@nixpkgs.nixlore.dev>
In-Reply-To: <599548@nixpkgs.nixlore.dev>
References: <599548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599548#issuecomment-7537231606
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599548 --checkout commit --tests`
Commit: `b8b5a6b9d676c3817343a657fc700d496a956d84`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- tests.writers.simple.fsharpNoNugetDeps
- tests.nixos-functions.nixos-test

  ✅ 2 tests built:

- nixpkgs-manual.tests.manpage-urls
- readarr.tests.smoke-test

  ✅ 33 packages built:

- avdump3
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-server
- nixpkgs-manual
- olympus
- pbm
- qbittorrent-cli
- readarr
- fsharplint
- tests.dotnet.cross-target.sdk_8_0
- tests.dotnet.cross-target.sdk_9_0
- dotnet-ef
- fantomas
- dotnet-outdated
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- godot3-mono
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.final-attrs.check-output
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
