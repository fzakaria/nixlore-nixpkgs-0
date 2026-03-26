From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-functional-tests: test failure: local-overlay-store - nix-functional-tests:stale-file-handle
Date: Thu, 26 Mar 2026 03:53:39 +0000
Message-ID: <496466.c4131452245@nixpkgs.nixlore.dev>
In-Reply-To: <496466@nixpkgs.nixlore.dev>
References: <496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496466#issuecomment-4131452245
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that this seems to have changed between Linux kernel 6.18 and 6.19. Going back to 6.18 "fixes" this test.
