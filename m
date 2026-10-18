From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] git: compress closure
Date: Sun, 18 Oct 2026 11:30:22 +0000
Message-ID: <572595.c6249388137@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595#issuecomment-6249388137
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Self-merging a PR for such a key package, with LLM assistance, strikes me as a bad idea.

Agree, particularly as this is a significant change and we're already past the deadline for potentially breaking changes to release-critical packages.

I'd like to give this a thorough review, but I'm not going to be able to do that straight away. In any case, I don't think this should be merged before 26.11 is branched off. Per #567567, that's scheduled for 16 November.
