From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringracers: darwin support
Date: Wed, 05 Nov 2025 22:34:26 +0000
Message-ID: <458891.rc2496411500@nixpkgs.nixlore.dev>
In-Reply-To: <458891.rc2496408368@nixpkgs.nixlore.dev>
References: <458891@nixpkgs.nixlore.dev> <458891.rc2496408368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458891#discussion_r2496411500
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix

(note that stdenv.shell and stdenvNoCC.shell are equal, still need to refactor that one out if I don't forget)
