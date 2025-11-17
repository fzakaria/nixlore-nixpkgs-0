From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.osmnx:_2.0.0_=E2=86=92_2.0.6?=
Date: Mon, 17 Nov 2025 08:16:31 +0000
Message-ID: <462328.rc2533104679@nixpkgs.nixlore.dev>
In-Reply-To: <462328.patch.8fec6e51d97f@nixpkgs.nixlore.dev>
References: <462328@nixpkgs.nixlore.dev> <462328.patch.8fec6e51d97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462328#discussion_r2533104679
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmnx/default.nix b/pkgs/development/python-modules/osmnx/default.nix
> @@ -30,10 +30,10 @@ buildPythonPackage rec {
>      owner = "gboeing";
>      repo = "osmnx";
>      tag = "v${version}";
> -    hash = "sha256-5IvohqEYYvFqAKOYreEsEKjzfJaqShYck2xCSQXXfyQ=";
> +    hash = "sha256-y2gKToDzG1IIcLN+hK/WeS+/z6MNabiIr+8Em1Ct72Q=";
>    };
>  
> -  build-system = [ hatchling ];

When this was changed in upstream ? I couldn't find it in changelog ?
