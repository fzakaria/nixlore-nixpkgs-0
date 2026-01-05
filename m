From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-converter: 0-unstable-2025-12-29 -> 1.0.0
Date: Mon, 05 Jan 2026 12:55:12 +0000
Message-ID: <477129.c3710306745@nixpkgs.nixlore.dev>
In-Reply-To: <477129@nixpkgs.nixlore.dev>
References: <477129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477129#issuecomment-3710306745
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use `finalAttrs` like in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/at/atproto-goat/package.nix instead of `let in`?
