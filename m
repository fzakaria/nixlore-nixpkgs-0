From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use finalAttrs.finalPackage.doCheck
Date: Sat, 18 Jul 2026 20:26:50 +0000
Message-ID: <543265.c5012802592@nixpkgs.nixlore.dev>
In-Reply-To: <543265@nixpkgs.nixlore.dev>
References: <543265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543265#issuecomment-5012802592
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my knowledge this is not documented, it's such a minor error to make and easy to fix treewide so personally i prefer it to not cause additional round trips during review.
At some point we hope to eliminate this annoyance.
