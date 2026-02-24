From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.1.18
Date: Tue, 24 Feb 2026 07:57:30 +0000
Message-ID: <447175.c3949874749@nixpkgs.nixlore.dev>
In-Reply-To: <447175@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175#issuecomment-3949874749
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix has been implemented in [v0.1.17](https://github.com/amber-lang/amber-lsp/releases/tag/v0.1.17), here's how I added a wapper to use the new env variable:

https://codeberg.org/beeb/.dotfiles/src/commit/90a1b482bd1c7707d273290944eff2347291e81a/pkgs/amber-lsp/default.nix
