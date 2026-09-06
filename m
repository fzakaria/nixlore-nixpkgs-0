From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faad2: 2.11.2 -> 2.11.3
Date: Sun, 06 Sep 2026 02:17:53 +0000
Message-ID: <554211.r5123818671@nixpkgs.nixlore.dev>
In-Reply-To: <554211@nixpkgs.nixlore.dev>
References: <554211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554211#pullrequestreview-5123818671
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good. diff is small and reasonable, we expect no breakage. built `faad2` and `faad2.tests` (seemingly the most important dependents) on x86_64-linux, where everything seems fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
