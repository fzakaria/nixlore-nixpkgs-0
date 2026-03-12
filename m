From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: 0.2.9 -> 0.3.0
Date: Thu, 12 Mar 2026 20:28:27 +0000
Message-ID: <485067.rc2927197520@nixpkgs.nixlore.dev>
In-Reply-To: <485067.rc2830804234@nixpkgs.nixlore.dev>
References: <485067@nixpkgs.nixlore.dev> <485067.rc2830804234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485067#discussion_r2927197520
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -47,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ;
>      pnpm = pnpm';
>      fetcherVersion = 1;

Fixed and thanks for the review!
