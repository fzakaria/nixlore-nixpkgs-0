From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaraco-path: unbreak on darwin
Date: Tue, 24 Nov 2026 20:01:45 +0000
Message-ID: <585954.rc4685786263@nixpkgs.nixlore.dev>
In-Reply-To: <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
References: <585954@nixpkgs.nixlore.dev> <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585954#discussion_r4685786263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix

Patches from unmerged PRs should be vendored: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
