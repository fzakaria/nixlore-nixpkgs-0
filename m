From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-demos: split out essential utilities as mesa-utils
Date: Sun, 24 May 2026 12:55:00 +0000
Message-ID: <519946.rc3294586735@nixpkgs.nixlore.dev>
In-Reply-To: <519946.rc3237937708@nixpkgs.nixlore.dev>
References: <519946@nixpkgs.nixlore.dev> <519946.rc3237937708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519946#discussion_r3294586735
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -50,7 +50,7 @@
>      # Firefox for reading the manual.
>      firefox
>  
> -    mesa-demos
> +    mesa-utils

I'll leave it as is
