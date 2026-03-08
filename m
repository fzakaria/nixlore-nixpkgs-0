From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparsePackages: init at 7.12.1
Date: Sun, 08 Mar 2026 01:39:24 +0000
Message-ID: <486083.rc2901092315@nixpkgs.nixlore.dev>
In-Reply-To: <486083.rc2900155989@nixpkgs.nixlore.dev>
References: <486083@nixpkgs.nixlore.dev> <486083.rc2900155989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486083#discussion_r2901092315
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/7.12.nix b/pkgs/development/libraries/science/math/suitesparse/7.12.nix

It is choosen to be consistent with the enableCuda option in original suitesparse package.
https://github.com/NixOS/nixpkgs/blob/aca4d95fce4914b3892661bcb80b8087293536c6/pkgs/development/libraries/science/math/suitesparse/default.nix#L13
