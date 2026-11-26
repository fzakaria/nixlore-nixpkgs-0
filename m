From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 13.0.0 -> 14.0.0
Date: Thu, 26 Nov 2026 19:19:54 +0000
Message-ID: <586727.r6079454602@nixpkgs.nixlore.dev>
In-Reply-To: <586727@nixpkgs.nixlore.dev>
References: <586727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586727#pullrequestreview-6079454602
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last comment - I'll approve even without a response to this, just want some more info.

It looks like your last force-push added opencc to the python deps.
Did you test that it actually works?
I don't personally know enough to go through and test it myself.

Even if it doesn't fully work, I'm at least testing that core features (like the rest of search) still work, so I'm fine approving this.
