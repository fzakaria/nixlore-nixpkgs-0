From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 4.5.2 -> 4.6.0
Date: Sun, 05 Oct 2025 19:19:44 +0000
Message-ID: <448930.rc2404626560@nixpkgs.nixlore.dev>
In-Reply-To: <448930.patch.eeac9f102e91@nixpkgs.nixlore.dev>
References: <448930@nixpkgs.nixlore.dev> <448930.patch.eeac9f102e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448930#discussion_r2404626560
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -168,6 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
>        vandenoever
>        doronbehar
>        orivej
> +      sarunint

Should be a separate commit.
