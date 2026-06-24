From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] curl: backport performance patch
Date: Wed, 24 Jun 2026 05:57:26 +0000
Message-ID: <525953.c4786324104@nixpkgs.nixlore.dev>
In-Reply-To: <525953@nixpkgs.nixlore.dev>
References: <525953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525953#issuecomment-4786324104
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was known, I guess noone picked up the patch override for lix https://github.com/NixOS/nixpkgs/pull/528906#issuecomment-4662501242 or any other solution including dropping the patch completely.
