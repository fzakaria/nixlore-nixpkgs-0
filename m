From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Fri, 05 Jun 2026 13:02:45 +0000
Message-ID: <527771.rc3362793978@nixpkgs.nixlore.dev>
In-Reply-To: <527771.rc3361782309@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.rc3361782309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3362793978
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -710,106 +710,136 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          systemd-boot-extraEntries
> +          systemd-boot-extraFiles
> +          systemd-boot-fallback
> +          systemd-boot-garbage-collect-entry
> +          systemd-boot-memtest86
> +          systemd-boot-memtestSortKey
> +          systemd-boot-netbootxyz
> +          systemd-boot-no-bootspec

Done
