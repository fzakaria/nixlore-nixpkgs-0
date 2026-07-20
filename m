From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: skip flakey test
Date: Mon, 20 Jul 2026 23:57:32 +0000
Message-ID: <542047.c5028559191@nixpkgs.nixlore.dev>
In-Reply-To: <542047@nixpkgs.nixlore.dev>
References: <542047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542047#issuecomment-5028559191
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I missed the timing. 

Yes, please open a PR and we can skip that test. 

I don’t think there’s much we can do in nixpkgs regarding the crate layout. I’ve noticed the same thing, but a quick look upstream and I don’t see any reports/efforts towards this.
