From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Wed, 29 Oct 2025 09:30:22 +0000
Message-ID: <456511.rc2472289339@nixpkgs.nixlore.dev>
In-Reply-To: <456511.rc2471398159@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.rc2471398159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2472289339
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix

existing pyobjc-* packages do not run tests, I will revisit this later but not as part of this PR

probably as part of update to 12.0
