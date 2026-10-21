From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ss14-launcher: rename from space-station-14-launcher; fix `__structuredAttrs` typo & `makeWrapperArgs`
Date: Wed, 21 Oct 2026 12:33:33 +0000
Message-ID: <576621.rc4336817898@nixpkgs.nixlore.dev>
In-Reply-To: <576621.r5599696846@nixpkgs.nixlore.dev>
References: <576621@nixpkgs.nixlore.dev> <576621.r5599696846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576621#discussion_r4336817898
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ss14/package.nix b/pkgs/by-name/ss/ss14/package.nix

```suggestion
  pname = "SS14.Launcher";
  pname = "ss14-launcher";
```
