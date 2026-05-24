From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quota-tracker: init at 0.1.35
Date: Sun, 24 May 2026 19:37:20 +0000
Message-ID: <520142.rc3295198306@nixpkgs.nixlore.dev>
In-Reply-To: <520142.patch.fa5f756f18d0@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev> <520142.patch.fa5f756f18d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142#discussion_r3295198306
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/quota-tracker.nix b/nixos/modules/services/misc/quota-tracker.nix
> @@ -0,0 +1,73 @@
> +{

This should be its own commit with the test

`nixos/quota-tracker: init module`

See https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions
