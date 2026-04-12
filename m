From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-25.11] python3Packages.pymupdf: 1.26.7 -> 1.27.2
Date: Sun, 12 Apr 2026 19:56:15 +0000
Message-ID: <508692.c4232627132@nixpkgs.nixlore.dev>
In-Reply-To: <508692@nixpkgs.nixlore.dev>
References: <508692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508692#issuecomment-4232627132
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~Uhm, doesn't 1.26.7 already have the fix? https://www.kb.cert.org/vuls/id/504749#solution~
> 
> Oh, you're updating from 1.26.6, I see. Mind cherry-picking [c88c22e](https://github.com/NixOS/nixpkgs/commit/c88c22e4c305821af1922f689998bf8d2f0d4d10) as well then? Then we'd have clean cherry-picks and correct commit messages.

@thunze done. Please take a look.
