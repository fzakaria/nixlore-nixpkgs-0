From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvheadend: re-add package and NixOS module
Date: Sat, 28 Nov 2026 14:31:08 +0000
Message-ID: <495752.c7240729769@nixpkgs.nixlore.dev>
In-Reply-To: <495752@nixpkgs.nixlore.dev>
References: <495752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495752#issuecomment-7240729769
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated Tvheadend to the latest unstable snapshot and included two commits from [tvheadend/tvheadend#2225](https://github.com/tvheadend/tvheadend/pull/2225), which is approved but not yet merged. AAC audio still doesn't work with the WebTV profile. There's a [separate upstream PR](https://github.com/tvheadend/tvheadend/pull/2117) for that, but I chose not to include it. I've also gone through the review comments.
