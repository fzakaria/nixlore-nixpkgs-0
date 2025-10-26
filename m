From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86Box-with-roms: 5.1 -> 5.2
Date: Sun, 26 Oct 2025 06:38:37 +0000
Message-ID: <455728.r3380442986@nixpkgs.nixlore.dev>
In-Reply-To: <455728@nixpkgs.nixlore.dev>
References: <455728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455728#pullrequestreview-3380442986
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I already tested the same diff earlier via `nix-update` and it LGTM. Probably wouldn't hurt to backport it to the new NixOS release too (I think that's OK to do?) but either way I tested this on x86_64-linux and aarch64-darwin and all LGTM.

Reviewed-by: jchv <jchv@users.noreply.github.com>
