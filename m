From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol_light: build against the default OCaml (5.4)
Date: Sat, 30 May 2026 14:40:48 +0000
Message-ID: <525966.c4583123883@nixpkgs.nixlore.dev>
In-Reply-To: <525966@nixpkgs.nixlore.dev>
References: <525966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525966#issuecomment-4583123883
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prooftree build on aarch64-darwin fails due to the ocaml-4.12.1 and gtksourceview-2.10.5 builds failing - so that's unrelated to this PR.
