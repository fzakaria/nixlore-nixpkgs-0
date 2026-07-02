From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: refactor to wrap helix, fix missing themes and grammars
Date: Thu, 02 Jul 2026 08:11:20 +0000
Message-ID: <529840.c4863601485@nixpkgs.nixlore.dev>
In-Reply-To: <529840@nixpkgs.nixlore.dev>
References: <529840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529840#issuecomment-4863601485
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cant I just bump [`tree-sitter-rust`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/tree-sitter-rust/default.nix) to latest version (0.24.2)? Or is overriding the only option since bumping the package would break stable `helix`?
