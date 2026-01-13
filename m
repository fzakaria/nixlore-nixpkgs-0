From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: remove --with-setjmp-type=setjmp on Darwin
Date: Tue, 13 Jan 2026 19:35:40 +0000
Message-ID: <477492.r3657574805@nixpkgs.nixlore.dev>
In-Reply-To: <477492@nixpkgs.nixlore.dev>
References: <477492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477492#pullrequestreview-3657574805
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> the minimum macOS version supported by nixpkgs (currently 10.14 I think?)

macOS 14, actually. Agreed that this seems long‐obsolete, and verified the build of `ruby_3_3`, `ruby_3_4`, and `ruby_4_0` on `aarch64-darwin`. Thanks!

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
