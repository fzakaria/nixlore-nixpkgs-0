From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pytest-rerunfailures: 15.1 -> 16.0.1
Date: Tue, 02 Sep 2025 21:53:27 +0000
Message-ID: <439716.c3246915737@nixpkgs.nixlore.dev>
In-Reply-To: <439716@nixpkgs.nixlore.dev>
References: <439716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439716#issuecomment-3246915737
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the version bump and the `meta.changelog` setting!

As this change causes [mass rebuilds](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds), please [rebase onto branch `staging` ](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) and have the PR target `staging`. (See [section «Staging»](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging) in `CONTRIBUTING.md` for the rationale.)
