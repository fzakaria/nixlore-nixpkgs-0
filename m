From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: 3.15.0 -> 3.15.1
Date: Thu, 01 Oct 2026 02:41:32 +0000
Message-ID: <568813.r5374327221@nixpkgs.nixlore.dev>
In-Reply-To: <568813@nixpkgs.nixlore.dev>
References: <568813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568813#pullrequestreview-5374327221
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff is *tiny* and i cant imagine it causing breakage. i don't know what r-ryantm is saying failed in `.passthru.tests`, but ive built `libaom` and `libaom.tests` just fine on x86_64-linux, as well as `libaom` on aarch64-{linux,darwin}

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
