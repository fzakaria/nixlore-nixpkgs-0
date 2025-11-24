From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 1.9.6 -> 2.0.0
Date: Mon, 24 Nov 2025 15:20:19 +0000
Message-ID: <454282.c3571327905@nixpkgs.nixlore.dev>
In-Reply-To: <454282@nixpkgs.nixlore.dev>
References: <454282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454282#issuecomment-3571327905
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Will merge once upstream will reply here:
> > 
> > * [[BUG]: 1.9.6 repeated errors formatting or even erasing SDcards, even known good card. raspberrypi/rpi-imager#1294 (comment)](https://github.com/raspberrypi/rpi-imager/issues/1294#issuecomment-3567012978)
> 
> I think that could be a windows specific problem. You haven't tested flashing already?

Correct, but I was more referring to the fact upstream hasn't made a GitHub release at the time I posted that comment. Now I verified the hash of `rpi-imager.src` is the same and I think we should be good to go.
