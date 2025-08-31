From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove packages with ehmry as upstream maintainer
Date: Sun, 31 Aug 2025 13:18:22 +0000
Message-ID: <438880.rc2312457484@nixpkgs.nixlore.dev>
In-Reply-To: <438880.patch.d789c7eb525f@nixpkgs.nixlore.dev>
References: <438880@nixpkgs.nixlore.dev> <438880.patch.d789c7eb525f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438880#discussion_r2312457484
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -1028,10 +1028,6 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
>    atomically updates the host OS, container images, portable service images or
>    other sources. Available as [systemd.sysupdate](opt-systemd.sysupdate).
>  
> -- [eris-server](https://codeberg.org/eris/eris-go), an implementation of the
> -  Encoding for Robust Immutable Storage (ERIS). Available as
> -  [services.eris-server](#opt-services.eris-server.enable).
> -

The release notes for an EOL release should certainly not be changed, right?
