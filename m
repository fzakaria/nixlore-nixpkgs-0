From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Sun, 21 Dec 2025 15:50:51 +0000
Message-ID: <470774.c3678921023@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3678921023
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched the issues and PR, and found this: https://github.com/NixOS/nixpkgs/pull/402057#pullrequestreview-2836452311

I knew this sounded familiar... @ShadowRZ do you have an idea why this could be happening?

What's even weirder is that I'm able to build locally just fine this time around - this time it's GHA failing. But I think there might be something deeper going on here then, that we should probably fix.

Edit: Also should have probably added you as reviewer in the first place, since you wrote the build scripts. Do you maybe want to be added as maintainer?
