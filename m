From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: drop
Date: Sun, 16 Nov 2025 15:48:08 +0000
Message-ID: <462267.r3470264409@nixpkgs.nixlore.dev>
In-Reply-To: <462267@nixpkgs.nixlore.dev>
References: <462267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462267#pullrequestreview-3470264409
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a rather large patch for this kind of fix, though considering that upstream (https://github.com/tremor-rs/tremor-runtime) hasn't seen any activity since ~10 months and https://github.com/tremor-rs/tremor-runtime/pull/2724 didn't even get a review, I'm doubtful it could get merged upstream in a reasonable timeframe.

I'd like the maintainers @humancalico and @happysalada to weigh in on how to proceed, but my recommendation is to merge this after the below comment is addressed.
