From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-desktop: init on version 4.5.0
Date: Thu, 30 Jul 2026 04:26:04 +0000
Message-ID: <519284.rc3679959028@nixpkgs.nixlore.dev>
In-Reply-To: <519284.patch.5ad1fbe44370@nixpkgs.nixlore.dev>
References: <519284@nixpkgs.nixlore.dev> <519284.patch.5ad1fbe44370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519284#discussion_r3679959028
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/duo-desktop.nix b/nixos/modules/services/security/duo-desktop.nix
> @@ -0,0 +1,73 @@
> +{

Please remember to add to `nixos/modules/module-list.nix`
