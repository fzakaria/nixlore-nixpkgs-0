From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Mon, 17 Nov 2025 17:10:27 +0000
Message-ID: <426611.c3542997611@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3542997611
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be best to get consensus early for whether we get this into 25.11 or not.

I'd vote for all getting in https://github.com/NixOS/nixpkgs/pull/461974, https://github.com/NixOS/nixpkgs/pull/461975, and this, as well as reverting https://github.com/NixOS/nixpkgs/commit/1ab437d8561bec9706026be67612adebc5454290 as @mweinelt mentioned above. That should have the best chances of getting the most important packages to function correctly.
