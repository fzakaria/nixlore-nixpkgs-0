From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python2: remove from top level, isolate to resholve
Date: Mon, 01 Jun 2026 19:10:23 +0000
Message-ID: <516241.c4595668072@nixpkgs.nixlore.dev>
In-Reply-To: <516241@nixpkgs.nixlore.dev>
References: <516241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516241#issuecomment-4595668072
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bats.tests` now fails to eval in `master`. Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/526836
