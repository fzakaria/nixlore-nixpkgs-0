From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.44.2 -> 0.46.0
Date: Wed, 10 Dec 2025 19:47:46 +0000
Message-ID: <469349.rc2608007668@nixpkgs.nixlore.dev>
In-Reply-To: <469349.patch.734f354d9dba@nixpkgs.nixlore.dev>
References: <469349@nixpkgs.nixlore.dev> <469349.patch.734f354d9dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469349#discussion_r2608007668
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix

Forgot to `lib.getExe`
