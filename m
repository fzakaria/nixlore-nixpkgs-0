From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.botan-bindings: Fix broken package AND haskellPackages.botan-low: Skip failing tests
Date: Mon, 01 Sep 2025 11:50:36 +0000
Message-ID: <430146.r3173340169@nixpkgs.nixlore.dev>
In-Reply-To: <430146@nixpkgs.nixlore.dev>
References: <430146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430146#pullrequestreview-3173340169
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh, well. I guess this is at least a kind of regression test … If you actually open PRs for failing test cases, I approve of this.

Since this is security critical, I confirmed that the patch is merged upstream.

You might consider entering yourself as a maintainer for these haskell packages, so that you get notified of future breakage.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
