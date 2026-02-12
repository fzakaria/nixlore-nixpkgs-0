From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clipman: init at 3.3.3
Date: Thu, 12 Feb 2026 23:50:30 +0000
Message-ID: <484357.rc2801587499@nixpkgs.nixlore.dev>
In-Reply-To: <484357.rc2801236661@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev> <484357.rc2801236661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357#discussion_r2801587499
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clipman/default.nix b/pkgs/development/python-modules/clipman/default.nix

Then:
```nix
# no tests
doCheck = false;
```
