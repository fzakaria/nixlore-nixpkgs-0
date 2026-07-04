From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adw-bluetooth: 1.0.0 -> 1.1.0, init NixOS module
Date: Sat, 04 Jul 2026 02:06:33 +0000
Message-ID: <522931.rc3522395709@nixpkgs.nixlore.dev>
In-Reply-To: <522931.patch.a875214e7d21@nixpkgs.nixlore.dev>
References: <522931@nixpkgs.nixlore.dev> <522931.patch.a875214e7d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522931#discussion_r3522395709
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -77,6 +77,8 @@
>  
>  - [ImmichFrame](https://immichframe.dev/), display your photos from Immich as a digital photo frame. Available as [services.immichframe](#opt-services.immichframe.enable).
>  
> +- [adw-bluetooth](https://github.com/ezratweaver/adw-bluetooth), a GNOME-inspired LibAdwaita Bluetooth applet. Available as [services.adw-bluetooth](#opt-services.adw-bluetooth.enable).

Why was this added to the 26.05 manual? `master` is 26.11 now.
