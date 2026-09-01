From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Tue, 01 Sep 2026 01:58:45 +0000
Message-ID: <558022.rc3900093286@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r3900093286
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/phrog.nix b/nixos/modules/services/display-managers/phrog.nix
> @@ -0,0 +1,123 @@
> +{

Please remember to register the module in `module-list.nix`
