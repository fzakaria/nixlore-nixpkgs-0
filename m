From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 14:01:53 +0000
Message-ID: <579996.c6471049293@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#issuecomment-6471049293
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was it. I have rebased this PR now onto yours and z3 is working as expected.
I also tried to run a very much non-trival formalization (https://github.com/jvanbruegge/binder_datatypes/blob/fixes-for-two-sided-typing/case_studies/POPLmark/POPLmark_2B.thy) and that worked now as well.
