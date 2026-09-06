From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.22.1 -> 0.22.2
Date: Sun, 06 Sep 2026 16:59:24 +0000
Message-ID: <542495.r5126008183@nixpkgs.nixlore.dev>
In-Reply-To: <542495@nixpkgs.nixlore.dev>
References: <542495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542495#pullrequestreview-5126008183
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good to me. diff looks like all reasonable hardening, and we see nothing nothing that would cause api breakage. built `libraw` on the three main platforms and `libraw.tests` on x86_64-linux just fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
