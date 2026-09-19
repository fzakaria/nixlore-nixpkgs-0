From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: uxn2 and uxncli at 1.0-unstable
Date: Sat, 19 Sep 2026 14:53:15 +0000
Message-ID: <564777.c5742826784@nixpkgs.nixlore.dev>
In-Reply-To: <564777@nixpkgs.nixlore.dev>
References: <564777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564777#issuecomment-5742826784
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs! Could you please squash the maintainer commits into a single `maintainers: add vkluna` commit, add `__structuredAttrs = true;` to the new packages, and run `nix fmt` to clear up any remaining lint errors?
