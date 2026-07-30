From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-26.05] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Thu, 30 Jul 2026 12:37:22 +0000
Message-ID: <539492.c5130890794@nixpkgs.nixlore.dev>
In-Reply-To: <539492@nixpkgs.nixlore.dev>
References: <539492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539492#issuecomment-5130890794
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, I got a hash mismatch:
> ┃ error: hash mismatch in fixed-output derivation '/nix/store/25v8svh4gnxsmkgzbxglylhp2lhdxnbq-cosmic-edit-1.2.0-vendor-staging.drv':
┃          specified: sha256-2E+98uWtahyQufoZTzdUtkwbuISsUHwlqOmMSpyi1O8=
┃             got:    sha256-/OnmUO7WFXvZPq+0nPe2BKbYZRR0Ku+V8+qeLWnYHPQ=
