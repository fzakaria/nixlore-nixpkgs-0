From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frei0r
Date: Wed, 05 Aug 2026 06:35:02 +0000
Message-ID: <549395.c5188406826@nixpkgs.nixlore.dev>
In-Reply-To: <549395@nixpkgs.nixlore.dev>
References: <549395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549395#issuecomment-5188406826
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that I don't have Darwin and missed that myself when I packaged it I put up a PR #549406 to fix the issue for Darwin. On the `qtwebengine` failure I looked at Hydra and it fails to build on Darwin there too and has for awhile. If you would be so kind to give that PR a test since I don't have the hardware I would appreciate that
