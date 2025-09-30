From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: fix broken gemdir that caused build failure
Date: Tue, 30 Sep 2025 15:56:27 +0000
Message-ID: <447420.c3352854145@nixpkgs.nixlore.dev>
In-Reply-To: <447420@nixpkgs.nixlore.dev>
References: <447420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447420#issuecomment-3352854145
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this PR results in a buildable and runnable executable, but @iljod we don't just need the PR title changed, the commit message should also adhere to [the commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) (with `pkgname: summary`)
