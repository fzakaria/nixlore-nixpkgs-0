From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 8.16.2 -> 9.4.0; python3.13 -> python3.14; fix build
Date: Mon, 02 Mar 2026 06:50:13 +0000
Message-ID: <494483.r3874385130@nixpkgs.nixlore.dev>
In-Reply-To: <494483@nixpkgs.nixlore.dev>
References: <494483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494483#pullrequestreview-3874385130
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, this basically is what my own changes to the derivation boil down to. Just waiting on a `aarch64-linux` build right now, though it may be awhile as my little m2 macbook air is trying to compile torch, which takes 30 minutes on the build servers.

Reviewed-by: sempiternal-aurora <sempiternal-aurora@users.noreply.github.com>
