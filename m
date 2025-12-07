From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mitmproxy-macos: fix download hash
Date: Sun, 07 Dec 2025 13:17:53 +0000
Message-ID: <468492.rc2596303252@nixpkgs.nixlore.dev>
In-Reply-To: <468492.patch.745c8ac60b4b@nixpkgs.nixlore.dev>
References: <468492@nixpkgs.nixlore.dev> <468492.patch.745c8ac60b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468492#discussion_r2596303252
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix

It is `binaryNativeCode` I guess, at least it's the case for the other package
