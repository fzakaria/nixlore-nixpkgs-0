From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2026.5.6 -> 2026.5.7
Date: Thu, 22 Oct 2026 01:46:47 +0000
Message-ID: <571577.rc4343766662@nixpkgs.nixlore.dev>
In-Reply-To: <571577.patch.345c1162ec21@nixpkgs.nixlore.dev>
References: <571577@nixpkgs.nixlore.dev> <571577.patch.345c1162ec21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571577#discussion_r4343766662
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -190,7 +190,7 @@ let
>      outputHash =
>        {
>          "aarch64-linux" = "sha256-ZdfDKrrcVpNImY8cYa9CPEwI7tuaoPn3kM6MXGGio2U=";

aarch64 hash is not updated?
