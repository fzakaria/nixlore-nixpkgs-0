From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: fix cross
Date: Wed, 15 Apr 2026 23:17:26 +0000
Message-ID: <462500.c4256331105@nixpkgs.nixlore.dev>
In-Reply-To: <462500@nixpkgs.nixlore.dev>
References: <462500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462500#issuecomment-4256331105
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build with `nix build .#pkgsCross.gnu64.bmake` it works on my aarch64-darwin, don't know why it's not working with `nixpkgs-review`
