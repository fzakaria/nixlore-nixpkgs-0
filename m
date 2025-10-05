From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-core: 2.48.2 -> 2.48.4
Date: Sun, 05 Oct 2025 21:29:31 +0000
Message-ID: <448942.rc2404676540@nixpkgs.nixlore.dev>
In-Reply-To: <448942.patch.5674d3db89a0@nixpkgs.nixlore.dev>
References: <448942@nixpkgs.nixlore.dev> <448942.patch.5674d3db89a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448942#discussion_r2404676540
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
> @@ -2,6 +2,7 @@
>    lib,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  fetchpatch,

```suggestion
```
Apparently unused.
