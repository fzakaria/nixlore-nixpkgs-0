From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.customisation: small performance improvements for `extendDerivation`
Date: Tue, 19 May 2026 19:03:54 +0000
Message-ID: <520652.c4491095748@nixpkgs.nixlore.dev>
In-Reply-To: <520652@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652#issuecomment-4491095748
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a few commits to further simplify the definition based on invariants from https://github.com/NixOS/nix/blob/master/src/libexpr/primops/derivation.nix.
