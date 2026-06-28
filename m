From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dpdk: 25.07 -> 26.03
Date: Sun, 28 Jun 2026 21:06:10 +0000
Message-ID: <534604.rc3488536198@nixpkgs.nixlore.dev>
In-Reply-To: <534604.patch.7f81f12bc73e@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev> <534604.patch.7f81f12bc73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604#discussion_r3488536198
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
> @@ -114,7 +115,8 @@ stdenv.mkDerivation rec {
>      platforms = lib.platforms.linux;
>      maintainers = with lib.maintainers; [
>        mic92
> +      stepbrobd

same
