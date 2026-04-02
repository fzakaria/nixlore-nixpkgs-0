From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.7.1 -> 4.7.5
Date: Thu, 02 Apr 2026 21:59:17 +0000
Message-ID: <505468.rc3030569009@nixpkgs.nixlore.dev>
In-Reply-To: <505468.patch.81ac01742477@nixpkgs.nixlore.dev>
References: <505468@nixpkgs.nixlore.dev> <505468.patch.81ac01742477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505468#discussion_r3030569009
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -68,13 +68,13 @@ let
> [...]
> +  version = "4.7.3";
>  
>    src = fetchFromGitHub {
>      owner = "noctalia-dev";
>      repo = "noctalia-shell";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-h5jMVGjgrfVPufMG3AMj/HGfU/EqU/4WEK7HCKhMN2E=";
> +    hash = "sha256-9VdmDb9bPI6AI338IivVHP0F2b+EkfcpKWuc5KWKzls=";

The new hash for 4.7.4 is `sha256-Ri42ejsn4xr7UoH84g2ILcrjQUw0NEFDQzEEkyo44i0=`.
