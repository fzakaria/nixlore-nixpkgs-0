From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_4: init at 4.13.2
Date: Thu, 08 Oct 2026 12:57:17 +0000
Message-ID: <521970.rc4219196719@nixpkgs.nixlore.dev>
In-Reply-To: <521970.patch.d085d3d29186@nixpkgs.nixlore.dev>
References: <521970@nixpkgs.nixlore.dev> <521970.patch.d085d3d29186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521970#discussion_r4219196719
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junit_4/package.nix b/pkgs/by-name/ju/junit_4/package.nix

```suggestion
    tag = "r${finalAttrs.version}";
```
nit, feel free to ignore
