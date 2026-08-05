From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.05] opencloud{,-web}: 7.0.0 -> 7.2.0
Date: Wed, 05 Aug 2026 19:16:31 +0000
Message-ID: <549569.c5196246133@nixpkgs.nixlore.dev>
In-Reply-To: <549569@nixpkgs.nixlore.dev>
References: <549569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549569#issuecomment-5196246133
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-build -A opencloud` on this branch on a Linux x86_64 machine, and I got the same output as you (with the cgroup and the missing NATS server errors).

I'm up for testing this PR and later PRs for 7.2.0 & 7.3.0 as well.
