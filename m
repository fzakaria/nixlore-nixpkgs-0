From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] elmPackages: migrate easily doable packages from internal nodePackages
Date: Sat, 15 Nov 2025 17:30:16 +0000
Message-ID: <461751.c3536702975@nixpkgs.nixlore.dev>
In-Reply-To: <461751@nixpkgs.nixlore.dev>
References: <461751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461751#issuecomment-3536702975
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of these were added by some other contributors. I'm quite heavy elm user but I'm also rather conservative. From overall elm packages I'm thinking about deprecating few I have full context for but these are Haskell.

I would say this PR might be good as is. With the more problematic bits (packages which take more effort) we can try to do it one by one. I can't really predict if we upset someone downstream or not.
