From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] libyaml: 0.2.5 -> 0.2.6
Date: Mon, 23 Nov 2026 19:47:18 +0000
Message-ID: <591200.r6028352837@nixpkgs.nixlore.dev>
In-Reply-To: <591200@nixpkgs.nixlore.dev>
References: <591200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591200#pullrequestreview-6028352837
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

read through upstream diff, seems fine and non-breaking. on {release,staging}-26.05 merge-base, built `libyaml` on all three major platforms and a few assorted revdeps on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
