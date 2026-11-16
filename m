From: "bear-dev" <bear-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Mon, 16 Nov 2026 00:40:48 +0000
Message-ID: <588520.c6904143954@nixpkgs.nixlore.dev>
In-Reply-To: <588520@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520#issuecomment-6904143954
X-GitHub-Login: bear-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FirelightFlagboy,
It looks like updating OrcaSlicer from 2.4.2 to 2.5.1 requires a few additional changes beyond Expat 2.10. This more comprehensive set of changes may be helpful as a reference:
https://github.com/haylinmoore/nixpkgs/commit/73c8b241d1866720463bfe342805f38186a96479#diff-d9a7ca343f93bf153a5d0f5502cdcbd1458ed9301eac7f047bfb78eb82ad698e
