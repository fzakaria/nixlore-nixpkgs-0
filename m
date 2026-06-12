From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iperf{2,3}: migrate to by-name, use finalAttrs, strictDeps, and structuredAttrs
Date: Fri, 12 Jun 2026 19:01:35 +0000
Message-ID: <531077.c4694375505@nixpkgs.nixlore.dev>
In-Reply-To: <531077@nixpkgs.nixlore.dev>
References: <531077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531077#issuecomment-4694375505
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guylamar2006 oh nice!  That's great.  iperf2 just got release 2.2.2.  The flag ship feature is improvement to locking/mutexes on ARM (raspberry pi) devices.  Would you be cool to bump the version while we are making the changes?

Oh wait.  I don't see the update at https://sourceforge.net/projects/iperf2/ - Please standby, I just asked the iperf2 maintainer, who's a friend of mine.
