From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.11] nixos/phpfpm: more aggressive hardening
Date: Wed, 25 Nov 2026 11:24:42 +0000
Message-ID: <592746.r6056737536@nixpkgs.nixlore.dev>
In-Reply-To: <592746@nixpkgs.nixlore.dev>
References: <592746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592746#pullrequestreview-6056737536
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

\*release management hat on\*

I'll discuss this with @Scrumplex to make a uniform decision.

\*release management hat off\*

In my opinion this is a good change, but it comes at a cost.  Personally, I strongly dislike squeezing this in just a few days prior to release. However, I do acknowledge the point that security should take precedence, given that PHP has been under constant fire these days.
