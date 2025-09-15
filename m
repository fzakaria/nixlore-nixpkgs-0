From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Mon, 15 Sep 2025 03:03:33 +0000
Message-ID: <443046.c3290314381@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3290314381
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why nixf-diagnose --auto-fix doesn't pick up a lot of unused `meta = with ...` patterns. Also eval seems to fail, will take a look later.
