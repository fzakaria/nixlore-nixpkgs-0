From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix systemdLibs dependency
Date: Fri, 15 Aug 2025 21:52:58 +0000
Message-ID: <433749.c3192847015@nixpkgs.nixlore.dev>
In-Reply-To: <433749@nixpkgs.nixlore.dev>
References: <433749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433749#issuecomment-3192847015
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like the other PR, this causes too many rebuilds to go to master, can you retarget the branch to staging? If you haven't done that before, there is an explanation in CONTRIBUTING.md in the root of the repo.
Thanks!
