From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Thu, 30 Jul 2026 03:43:08 +0000
Message-ID: <531390.rc3679785652@nixpkgs.nixlore.dev>
In-Reply-To: <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3679785652
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ergohaven-entropy.nix b/nixos/modules/programs/ergohaven-entropy.nix
> @@ -0,0 +1,26 @@
> +{

Make sure to register the module in `nixos/modules/module-list.nix`
