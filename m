From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chisel-client: init add chisel-client Service
Date: Thu, 30 Jul 2026 05:33:52 +0000
Message-ID: <479710.rc3680255125@nixpkgs.nixlore.dev>
In-Reply-To: <479710.patch.132de35e2181@nixpkgs.nixlore.dev>
References: <479710@nixpkgs.nixlore.dev> <479710.patch.132de35e2181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479710#discussion_r3680255125
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/chisel-client.nix b/nixos/modules/services/networking/chisel-client.nix
> @@ -0,0 +1,146 @@
> +{

Please remember to add to `nixos/modules/module-list.nix`
