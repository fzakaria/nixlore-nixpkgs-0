From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.7 -> 1.8.8
Date: Sat, 28 Nov 2026 04:01:31 +0000
Message-ID: <593889.r6095642686@nixpkgs.nixlore.dev>
In-Reply-To: <593889@nixpkgs.nixlore.dev>
References: <593889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593889#pullrequestreview-6095642686
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

read through the upstream diff, looks tiny and unlikely to cause problems. on merge-base(master, staging), built `libblake3` on all three major platforms and built all direct dependents on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
