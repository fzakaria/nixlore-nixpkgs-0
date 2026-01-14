From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Wed, 14 Jan 2026 13:27:59 +0000
Message-ID: <444257.r3660723739@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#pullrequestreview-3660723739
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I find it disappointing that we are adding features to `coqPackages` without adding them at the same time to `rocqPackages` as this creates even more reasons not to migrate.

But at the same time, I am very much in favor of this new feature.

So if the people that have been involved in the PR discussion (and are still responsive) can confirm that this is the way to go (introduce it only in `coqPackages` first), then I can merge the PR.

Reviewed-by: Zimmi48 <Zimmi48@users.noreply.github.com>
