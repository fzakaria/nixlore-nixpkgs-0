From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rauthy: 0.35.2 -> 0.36.0
Date: Wed, 15 Jul 2026 19:58:26 +0000
Message-ID: <541589.r4707690290@nixpkgs.nixlore.dev>
In-Reply-To: <541589@nixpkgs.nixlore.dev>
References: <541589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541589#pullrequestreview-4707690290
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only "breaking" change seems to be made to the config parser, which doesn't seem like a major change.

Rauthy 0.36.0 support secrets from a separate file now which is very useful for NixOS.

Reviewed-by: ungeskriptet <ungeskriptet@users.noreply.github.com>
