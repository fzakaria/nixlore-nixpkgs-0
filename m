From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: unbreak on darwin by using apple-sdk_15
Date: Sun, 10 Aug 2025 09:20:11 +0000
Message-ID: <432470.r3103547886@nixpkgs.nixlore.dev>
In-Reply-To: <432470@nixpkgs.nixlore.dev>
References: <432470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432470#pullrequestreview-3103547886
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested it, it's basically the same changes as my pr. Still yet to test ~~nixpkgs-review~~, and ~~passthru.tests~~.

UPDATE the passthru tests seem to work fine, still nixosTests todo.

So you can tick tested result via bin, tested on x86-darwin, passthru tests, nixpkgs review and fits in contributing.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
