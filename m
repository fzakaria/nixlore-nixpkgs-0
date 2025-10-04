From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kicost: init at 1.1.20
Date: Sat, 04 Oct 2025 22:58:49 +0000
Message-ID: <447551.rc2404199027@nixpkgs.nixlore.dev>
In-Reply-To: <447551.rc2404198452@nixpkgs.nixlore.dev>
References: <447551@nixpkgs.nixlore.dev> <447551.rc2404198452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447551#discussion_r2404199027
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix

Yes, but this library uses it for some reason :cry: 

https://github.com/hildogjr/KiCost/blob/813d188ab5578d2b4995759cd8edf328c61e01b6/kicost/kicost_gui.py#L48
