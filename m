From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Implement services.lprint (MVP)
Date: Thu, 30 Jul 2026 05:27:15 +0000
Message-ID: <490740.rc3680224383@nixpkgs.nixlore.dev>
In-Reply-To: <490740.patch.382358f17ca4@nixpkgs.nixlore.dev>
References: <490740@nixpkgs.nixlore.dev> <490740.patch.382358f17ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490740#discussion_r3680224383
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lprint.nix b/nixos/modules/services/misc/lprint.nix
> @@ -0,0 +1,34 @@
> +{

Please remember to add to `nixos/modules/module-list.nix`
