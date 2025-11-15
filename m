From: "adamscott" <adamscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish on darwin
Date: Sat, 15 Nov 2025 18:47:21 +0000
Message-ID: <461406.c3536769645@nixpkgs.nixlore.dev>
In-Reply-To: <461406@nixpkgs.nixlore.dev>
References: <461406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461406#issuecomment-3536769645
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, it doesn't seem related at all to `nixpkgs` pkgs. I'm having this issue using 25.05 and the last update of `fish` is [2 months ago](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/fi/fish/package.nix#L378), `python313` is [4 months ago](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/development/interpreters/python/cpython/default.nix#L795) and `python313Packages.pexpect` is [a month ago](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/development/python-modules/pexpect/default.nix#L35).
