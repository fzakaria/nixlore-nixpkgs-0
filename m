From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Wed, 28 Oct 2026 13:37:06 +0000
Message-ID: <528088.r5683509754@nixpkgs.nixlore.dev>
In-Reply-To: <528088@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#pullrequestreview-5683509754
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM as long as there are no cross-compilation regressions in the set itself or in the reverse deps (assuming there are working reverse deps. just try a few which use these packages and it'll be ok)

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
