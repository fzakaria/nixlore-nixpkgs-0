From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 21:28:25 +0000
Message-ID: <569770.r5540065532@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#pullrequestreview-5540065532
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't reviewed in any detail as there are merge conflicts to resolve. The conflicts with `master` seem to be versions, hashes, and changes to `installPhase`.

I did spot a couple things in a surface-level read over the diff, though. Mostly comments that look like they were dropped accidentally:
