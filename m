From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: Add info output + add myself as maintainer
Date: Fri, 20 Nov 2026 20:13:51 +0000
Message-ID: <487343.r5998749638@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343#pullrequestreview-5998749638
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120201351.kUe4nH0kD05XIzSBpfCcc3-Ex83VtQNgVYrJCbyPf7I@z>

Approved.

LGTM.

This doesn't need to go to staging though, `master` is fine for this level of rebuilds (187 on Linux, 120 on Darwin).
If you can retarget to `master` and ping me in 3 days, after branch off, I'll merge.

Reviewed-by: r-vdp <r-vdp@users.noreply.github.com>
