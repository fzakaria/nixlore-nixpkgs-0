From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapac: init at 0.9.3
Date: Sun, 27 Jul 2025 07:07:49 +0000
Message-ID: <428745.c3124138635@nixpkgs.nixlore.dev>
In-Reply-To: <428745@nixpkgs.nixlore.dev>
References: <428745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428745#issuecomment-3124138635
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix code aside, what's the use of it in Nix(pkgs, OS) ecosystem?
1. It doesn't support Nix.
2. Nix(pkgs, OS) already provides a way to manage your system declaratively[^1].

[^1]: k, that's not really an argument, cuz we provide a package and a module for Guix; but on the other hand, Guix's as hermetic and determinate as Nix(pkgs).

Would it be useful for non-NixOS Nix users? I doubt, cuz they already laid their hands on Nix.
