From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}: 8 -> 10
Date: Thu, 10 Dec 2026 12:58:00 +0000
Message-ID: <599548.c7586783900@nixpkgs.nixlore.dev>
In-Reply-To: <599548@nixpkgs.nixlore.dev>
References: <599548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599548#issuecomment-7586783900
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599548`
Commit: `b8b5a6b9d676c3817343a657fc700d496a956d84`

---
### `aarch64-darwin`

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ✅ 23 packages built:

- fantomas
- fsharplint
- dotnet-outdated
- tests.dotnet.cross-target.sdk_8_0
- dotnet-ef
- tests.dotnet.cross-target.sdk_9_0
- tests.dotnet.final-attrs.check-output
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
- tests.dotnet.final-attrs.output-matches-const
- nixpkgs-manual
