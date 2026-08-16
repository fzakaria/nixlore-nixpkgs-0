From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/testing: don't require kvm if only containers are specified
Date: Sun, 16 Aug 2026 16:09:13 +0000
Message-ID: <538271.c5308366804@nixpkgs.nixlore.dev>
In-Reply-To: <538271@nixpkgs.nixlore.dev>
References: <538271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538271#issuecomment-5308366804
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry should have had a look earlier. Plz feel free to ping more aggressively next time.

Same.

> Can you rebase and merge onto nixos-test as the nixpkgs-branch-check says, please?

Ah good catch!

@winterqt yeah this needs to go to `staging-nixos`. If the `nixosTests.nixos-test-driver` tests still build afterwards, feel free to merge at your own discretion.
