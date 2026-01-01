From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallia: 2.0.1 -> 2.0.2
Date: Thu, 01 Jan 2026 07:24:53 +0000
Message-ID: <475809.rc2656142506@nixpkgs.nixlore.dev>
In-Reply-To: <475809.patch.928b950a0ea2@nixpkgs.nixlore.dev>
References: <475809@nixpkgs.nixlore.dev> <475809.patch.928b950a0ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475809#discussion_r2656142506
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gallia/package.nix b/pkgs/by-name/ga/gallia/package.nix
> @@ -8,14 +8,14 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "gallia";
> -  version = "2.0.1";
> +  version = "2.0.2";


Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475809`
Commit: `928b950a0ea25dc3d3d6edc47e24f0457ab982b2`

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gallia
- gallia.dist
