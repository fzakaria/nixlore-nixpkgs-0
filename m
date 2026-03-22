From: "demic-dev" <demic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gephipy: init at 0.0.2
Date: Sun, 22 Mar 2026 18:29:56 +0000
Message-ID: <501711.rc2971886331@nixpkgs.nixlore.dev>
In-Reply-To: <501711.rc2971824880@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev> <501711.rc2971824880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711#discussion_r2971886331
X-GitHub-Login: demic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gephipy/default.nix b/pkgs/development/python-modules/gephipy/default.nix

I canceled the line that ran pytest's hook because fetching from pypi doesn't include tests
