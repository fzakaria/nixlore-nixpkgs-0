From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: fix for Linux 6.1.y
Date: Wed, 17 Dec 2025 17:55:48 +0000
Message-ID: <471732.r3588928943@nixpkgs.nixlore.dev>
In-Reply-To: <471732@nixpkgs.nixlore.dev>
References: <471732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471732#pullrequestreview-3588928943
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

what speaks against using `whenAtLeast` for `GOOGLE_FRAMEBUFFER_COREBOOT`? Full revert seems exessive
