From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: fix build with system libs
Date: Sat, 07 Nov 2026 16:17:19 +0000
Message-ID: <584299.r5813544814@nixpkgs.nixlore.dev>
In-Reply-To: <584299@nixpkgs.nixlore.dev>
References: <584299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584299#pullrequestreview-5813544814
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds, links properly (can see `libzstd.so.1` with ldd), and was able to build one of their example projects just fine. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
