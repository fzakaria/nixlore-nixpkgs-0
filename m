From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak.plugins.keycloak-metrics-spi: drop
Date: Tue, 14 Jul 2026 11:21:52 +0000
Message-ID: <541722.rc3578500116@nixpkgs.nixlore.dev>
In-Reply-To: <541722.patch.edddd2ed0243@nixpkgs.nixlore.dev>
References: <541722@nixpkgs.nixlore.dev> <541722.patch.edddd2ed0243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541722#discussion_r3578500116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix

Please add an alias gated behind config.allowAliases
