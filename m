From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: 0.8.1 -> 0.8.2
Date: Sat, 29 Nov 2025 10:35:06 +0000
Message-ID: <466188.c3591549131@nixpkgs.nixlore.dev>
In-Reply-To: <466188@nixpkgs.nixlore.dev>
References: <466188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466188#issuecomment-3591549131
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine there's a chance it could.

I think we're probably talking about testing with something like glxgears or SuperTuxKart .

I imagine in a FHS Environment (which you would have while running games outside of few FOSS on nixpkgs), that wouldn't really matter.

I just opened the PR because I felt like that would have been better than to throw away my local changes before going to bed. I actually didn't think to check the diff for newly dynamic loaded stuff. To get the goalpost moving, I suppose.
