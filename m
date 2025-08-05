From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: dep libsoup is EOL
Date: Tue, 05 Aug 2025 00:14:20 +0000
Message-ID: <431058.c3152857735@nixpkgs.nixlore.dev>
In-Reply-To: <431058@nixpkgs.nixlore.dev>
References: <431058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431058#issuecomment-3152857735
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webkitgtk_4_1` or `webkitgtk_6_0` does not depend on libsoup 2.

https://github.com/NixOS/nixpkgs/blob/a2a0f504c991b6c91722063f1d7c7c8e08987db4/pkgs/top-level/all-packages.nix#L9552-L9565
