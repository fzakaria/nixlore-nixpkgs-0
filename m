From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sat, 19 Sep 2026 15:55:23 +0000
Message-ID: <524417.c5743263610@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-5743263610
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was planning on starting to add patches for them to support passage. In the meantime marking them as broken is preferable to silent failure.

Yeah, I'd recommend to mark everything you didn't explicitly test as broken and then merge this.

> but I already have little hope that this gets merged anytime soon either, so I abstained from any further changes

Oh I do have commit bit, I just didn't get to reviewing this specific PR yet, sorry.
So my proposal is, mark things as broken, then I'd merge.
