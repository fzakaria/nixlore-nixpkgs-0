From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haruna: 1.4.0 -> 1.6.0
Date: Sat, 01 Nov 2025 07:32:02 +0000
Message-ID: <457091.c3475897056@nixpkgs.nixlore.dev>
In-Reply-To: <457091@nixpkgs.nixlore.dev>
References: <457091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457091#issuecomment-3475897056
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing that out. I had this as a local patch that I've been using but obviously should have checked before submitting the PR.

That being said, I would argue that mine is better as it adds support for more subs and makes the build significantly less verbose as a consequence of setting the correct environment.
