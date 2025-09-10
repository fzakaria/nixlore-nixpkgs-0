From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 14:16:56 +0000
Message-ID: <441746.r3206375070@nixpkgs.nixlore.dev>
In-Reply-To: <441746@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#pullrequestreview-3206375070
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sure you're already aware of the different behaviour of path concatenation, interpolation, etc...

But just for my own understanding, and to try and understand the motivation behind the new/old impl, I'll ask the stupid questions anyway:
