From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Thu, 30 Jul 2026 03:55:47 +0000
Message-ID: <540530.rc3679836303@nixpkgs.nixlore.dev>
In-Reply-To: <540530.patch.01cc62cd183a@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.patch.01cc62cd183a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3679836303
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -0,0 +1,123 @@
> +# adapted from upstream

Please make sure to register the module in `nixos/modules/module-list.nix`
