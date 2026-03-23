From: "pho3nixf1re" <pho3nixf1re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python31{2,3}Packages.localstack-ext: build error due to missing dependencies
Date: Mon, 23 Mar 2026 17:18:47 +0000
Message-ID: <497663.c4112309718@nixpkgs.nixlore.dev>
In-Reply-To: <497663@nixpkgs.nixlore.dev>
References: <497663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497663#issuecomment-4112309718
X-GitHub-Login: pho3nixf1re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong, this is _not_ working after removing more of those packages. Seems it needs more than just the ones declared in localstack's package. Either that or it needs an update but my goal here  is to get it installing again.
