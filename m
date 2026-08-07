From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Fri, 07 Aug 2026 17:08:30 +0000
Message-ID: <550208.c5219928555@nixpkgs.nixlore.dev>
In-Reply-To: <550208@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#issuecomment-5219928555
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, ~~what fresh hell is this~~ where are licenses formally defined because that looks suspiciously like another EDSL? I know that there’s a check-meta — does it handle licenses? What is the canonical format? I want to avoid growing a predicate into a SAT solver and am much more concerned now than I was with my previous understanding of how the licenses are laid out.
