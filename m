From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] engelsystem: 3.7.0 -> 3.7.1
Date: Sat, 03 Oct 2026 21:27:40 +0000
Message-ID: <569861.r5402833026@nixpkgs.nixlore.dev>
In-Reply-To: <569861@nixpkgs.nixlore.dev>
References: <569861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569861#pullrequestreview-5402833026
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport builds fine on x86_64-linux, NixOS test fails with the same issue as on unstable.
I'll still let nixpkgs-review-gha run to confirm it builds fine on aarch64.
