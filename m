From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix runtime crashes
Date: Sun, 13 Sep 2026 20:05:55 +0000
Message-ID: <562609.r5191959556@nixpkgs.nixlore.dev>
In-Reply-To: <562609@nixpkgs.nixlore.dev>
References: <562609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562609#pullrequestreview-5191959556
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't particularly like doing it this way, but I'm not against it if it makes more printers work.

Would there be potential to remove/simplify a lot of the wrapping and patching that we're currently doing?
