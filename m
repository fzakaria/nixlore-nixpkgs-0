From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-checkup: drop
Date: Thu, 22 Oct 2026 22:11:17 +0000
Message-ID: <577530.c6352428758@nixpkgs.nixlore.dev>
In-Reply-To: <577530@nixpkgs.nixlore.dev>
References: <577530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577530#issuecomment-6352428758
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This obviously doesn't work in hindsight. However using the alias route over top-level/alias.nix does not pick up it up or warns that the passExtension alias is still in use. Will try to figure this one out, for now unusable.
