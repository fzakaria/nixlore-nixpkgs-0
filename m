From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: 3.24.6 -> 3.25.2; bulk upgrade of petsc related packages
Date: Mon, 22 Jun 2026 20:49:07 +0000
Message-ID: <519873.rc3455346721@nixpkgs.nixlore.dev>
In-Reply-To: <519873.patch.863a37b6d40b@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev> <519873.patch.863a37b6d40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873#discussion_r3455346721
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix

gnumake uses `makefile` by default, no?
