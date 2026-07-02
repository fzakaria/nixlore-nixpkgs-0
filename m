From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.9.2 -> 2.10.0, update source
Date: Thu, 02 Jul 2026 13:52:00 +0000
Message-ID: <537648.rc3513570936@nixpkgs.nixlore.dev>
In-Reply-To: <537648.patch.489562d3b1e8@nixpkgs.nixlore.dev>
References: <537648@nixpkgs.nixlore.dev> <537648.patch.489562d3b1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537648#discussion_r3513570936
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncdu/1.nix b/pkgs/by-name/nc/ncdu/1.nix

While we're at it,
```nix
__structuredAttrs = true;
strictDeps = true;
```
