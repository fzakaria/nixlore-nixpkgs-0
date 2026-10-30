From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 30 Oct 2026 09:55:52 +0000
Message-ID: <524420.rc4422417990@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4419503649@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4419503649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4422417990
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pelican-panel.nix b/nixos/tests/pelican-panel.nix
> @@ -0,0 +1,38 @@
> +{ lib, ... }:

There used to be a more complete test suite but it got accidentally deleted, see here and the previous couple comments: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-5117544111
