From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bequiet-udev-rules: init at 0-unstable-2026-02-19; nixos/hardware: init bequiet (udev rules for bequiet peripherals [mice and keyboards])
Date: Thu, 30 Jul 2026 05:31:11 +0000
Message-ID: <492195.rc3680243589@nixpkgs.nixlore.dev>
In-Reply-To: <492195.patch.8528eac2af42@nixpkgs.nixlore.dev>
References: <492195@nixpkgs.nixlore.dev> <492195.patch.8528eac2af42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492195#discussion_r3680243589
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/bequiet.nix b/nixos/modules/hardware/bequiet.nix
> @@ -0,0 +1,17 @@
> +{

Please remember to add to `nixos/modules/module-list.nix`
