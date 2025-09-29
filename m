From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civetweb: allow the OS to set the stack size
Date: Mon, 29 Sep 2025 14:29:35 +0000
Message-ID: <445597.r3280176755@nixpkgs.nixlore.dev>
In-Reply-To: <445597@nixpkgs.nixlore.dev>
References: <445597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445597#pullrequestreview-3280176755
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like it should be linked to https://github.com/civetweb/civetweb/blob/cafd5f8fae3b859b7f8c29feb03ea075c7221497/CMakeLists.txt#L56, I pushed this.

Would be great to figure out the significance of the default 102400 value too, but not very crucial.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
