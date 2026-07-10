From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: enable __structuredAttrs + strictDeps, cleanup
Date: Fri, 10 Jul 2026 21:18:08 +0000
Message-ID: <540340.rc3562047427@nixpkgs.nixlore.dev>
In-Reply-To: <540340.patch.b2df76a3ec45@nixpkgs.nixlore.dev>
References: <540340@nixpkgs.nixlore.dev> <540340.patch.b2df76a3ec45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540340#discussion_r3562047427
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix

```suggestion
      changelog = "https://github.com/erlang/rebar3/releases/tag/${version}";
```
