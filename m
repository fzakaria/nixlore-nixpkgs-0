From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Maintainers inactive for over a year
Date: Thu, 22 Oct 2026 23:19:07 +0000
Message-ID: <576595.c6353465391@nixpkgs.nixlore.dev>
In-Reply-To: <576595@nixpkgs.nixlore.dev>
References: <576595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576595#issuecomment-6353465391
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a bit confused. I am listed under “never contributed“, but i added myself as maintainer of the `oxygenfonts` package as part of a fix in PR [#512963](https://github.com/NixOS/nixpkgs/pull/512963) just a few months ago. It got merged, so surely this counts as a contribution.
>          The list ends at 2025. Did the query maybe not include people who only have contributions in 2026?

@VarNepvius I'm not entirely sure how the list was produced, but that is probably the case. IMO, your situation is completely fine. Did you ever receive an org invitation? I don't see the badge on your profile, so being outside the org might be why you got that "never contributed" result.

The maintainer README mentions a 3 month inactivity rule, but it isn't strictly enforced, especially since updates or failures are rare for some packages. We obviously love it when maintainers can actively participate by reviewing other people's PRs or opening issues for broken packages, but everyone has their own bandwidth, and that is perfectly okay.

So far, I've only opened PRs for maintainers inactive between 2014 and 2019, since they are the most likely to be genuinely inactive. One of them actually was active; they just maintain a single package that hasn't needed updates in years. Reaching out was still fruitful, though, because it helped me notice they hadn't accepted their org invite, and I was able to help them request a new one! :)
