From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: alphabetize
Date: Sat, 29 Nov 2025 21:01:01 +0000
Message-ID: <466043.c3591936474@nixpkgs.nixlore.dev>
In-Reply-To: <466043@nixpkgs.nixlore.dev>
References: <466043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466043#issuecomment-3591936474
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we'd like to continue this in the next release, I would *highly* recommend this to be automated and introduced in CI

As it stands, this gets very annoying in mass edits like https://github.com/NixOS/nixpkgs/pull/466359 and https://github.com/NixOS/nixpkgs/pull/466373, with no real good way to quickly fix things. There's also a realistic problem for regular contributors here, as the idea the docs *should* be alphabetized is not documented or ever checked/enforced. It seems this has already created issues, where in the last day some entries have been misplaced
