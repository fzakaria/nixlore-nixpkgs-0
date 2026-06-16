From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 16 Jun 2026 19:04:33 +0000
Message-ID: <530494.r4509496339@nixpkgs.nixlore.dev>
In-Reply-To: <530494@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#pullrequestreview-4509496339
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your first contribution to nixpkgs!  One big thing I noticed looking at the files you committed is that they're fetching binaries.  When possible, we try to build packages from source.  Also, to keep the commit log clean, please refactor your commits so that the maintainer commit is followed by *two* commits, one initiating each package.  Feel free to ping me if you have any questions.
