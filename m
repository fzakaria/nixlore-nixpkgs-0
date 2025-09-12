From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Fri, 12 Sep 2025 18:59:48 +0000
Message-ID: <442388.c3286499153@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3286499153
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For that we agreed to follow Diátaxis, which prescribes descriptive, present-tense statements.

Where did you read that? I couldn't find it. I'd like to stick to their advice, so I'm genuinely interested.

> Python

Python [`tempfile`](https://docs.python.org/3/library/tempfile.html#tempfile.mkdtemp) seems to be a mix. So is Haskell [`Data.List`](https://hackage.haskell.org/package/base-4.21.0.0/docs/Data-List.html).
Java [`ArrayList`](https://docs.oracle.com/javase/8/docs/api/java/util/ArrayList.html) uses present tense.

-----

Ultimately what I care about is that we make an informed decision, document it, and then apply it.

- Topic https://github.com/NixOS/nixpkgs/issues/387072
