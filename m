From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 25 Aug 2026 03:16:06 +0000
Message-ID: <535735.c5404591807@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5404591807
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Uhm why does it have an open todo-list and says "Draft" in the body when the PR isn't? ANd I want to see your basement if you can nixpkgs-review this :p
> > Anyways, blocking preemptively to make sure no overexcited committer merges this.
> > Yes, I know of the original PR and I do want to see it eventually.
> > However, downstream glibc patches are a massive danger-zone since we affect literally every process (short of static builds with musl, I know I know) of something built with Nix. I'll need to reserve a bunch of hours to look into this and this absolutely won't happen in the next few weeks.
> 
> FYI, you're gatekeeping this change 2 months without a single line of technical review.
> 
> Do you still plan to review? Is your comment here only to block my contribution?
> 
> Some clarification would be great.

I mean this has a merge conflict also it's a big change sometimes folks get busy with life please don't just automatically assume stuff is out of malice. You can bring it up in the NixOS discourse forums and the Matrix chat if you want to discuss it with people.
