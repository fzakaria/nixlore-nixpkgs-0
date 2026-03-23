From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blivet: fix dbus dependency
Date: Mon, 23 Mar 2026 23:55:08 +0000
Message-ID: <501855.rc2978254000@nixpkgs.nixlore.dev>
In-Reply-To: <501855.rc2977875979@nixpkgs.nixlore.dev>
References: <501855@nixpkgs.nixlore.dev> <501855.rc2977875979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501855#discussion_r2978254000
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix

Doesn't work since this package is used as a library not a program, ignore me.
