From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocover-cobertura: 1.3.0 -> 1.4.0
Date: Wed, 20 Aug 2025 16:25:44 +0000
Message-ID: <433638.rc2288686541@nixpkgs.nixlore.dev>
In-Reply-To: <433638.patch.10fed2daa4a8@nixpkgs.nixlore.dev>
References: <433638@nixpkgs.nixlore.dev> <433638.patch.10fed2daa4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433638#discussion_r2288686541
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gocover-cobertura/package.nix b/pkgs/by-name/go/gocover-cobertura/package.nix
> @@ -6,17 +6,17 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-Cxv1iuCYHSI0BFR1OLbeDIQfVLlMDxlTgU7ljpXWHjU=";
> +    sha256 = "sha256-9KYNK6YV+iYB5Mmporzzw0aYTPCanvX7JALoP72dMtU=";
>    };
>  
> -  deleteVendor = true;
> -  vendorHash = "sha256-b1fUikmBnc+q0KsRhK9p4VJjVnt6XFjmX9AE48TAxXg=";
> +  deleteVendor = false;

```suggestion

```
