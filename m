From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ariang
Date: Sun, 14 Jun 2026 16:24:36 +0000
Message-ID: <523144.c4702348092@nixpkgs.nixlore.dev>
In-Reply-To: <523144@nixpkgs.nixlore.dev>
References: <523144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523144#issuecomment-4702348092
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would much rather merge the patch to the lockfile TBH, upstream doesn't want to update the lockfile and we will run into issues regarding that sooner or later. Or maybe build the package from a fork that has a modern lockfile.
