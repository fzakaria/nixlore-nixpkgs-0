From: "noahcout" <noahcout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Fri, 28 Aug 2026 17:13:08 +0000
Message-ID: <516682.c5455495698@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-5455495698
X-GitHub-Login: noahcout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing: what do you guys think, should the old `logseq` name point to `logseq_2`, `logseq-og` or neither.

Just going to say I believe `logseq` should point to the new `logseq_2`. If you look at [this post](https://logseq.io/page/b2ad9ce1-9cb7-4436-8083-54cb4516d324/df4dc09d-0a12-4c87-904e-22a9bf4c350a) they are basically saying that `logseq-og` will only be maintained and not receive newer features. I think future users wanting to start using `logseq` would likely want to get started with the version with all features.
