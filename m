From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.66 -> 0.9.67
Date: Sun, 27 Jul 2025 10:52:03 +0000
Message-ID: <427486.c3124304832@nixpkgs.nixlore.dev>
In-Reply-To: <427486@nixpkgs.nixlore.dev>
References: <427486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427486#issuecomment-3124304832
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can try again with an empty hash and see if I get that one. Do I need to do anything other than `nix-build -A readest`?

Yes, that should be enough. I did this for all the hashes and they're correct.

I also updated `nixpkgs-review-gha` and it passes, now.
