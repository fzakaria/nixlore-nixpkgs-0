From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZoneMinder 1.37.x Path Traversal via files view
Date: Wed, 14 Oct 2026 19:08:50 +0000
Message-ID: <568128.c6176189060@nixpkgs.nixlore.dev>
In-Reply-To: <568128@nixpkgs.nixlore.dev>
References: <568128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568128#issuecomment-6176189060
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/572538 which upgrades ZoneMinder to 1.38.6 in NixOS unstable/26.11.

I'm evaluating whether ZoneMinder 1.36.x in NixOS 25.11 is affected and/or whether 1.36.39 contains fixes for these issues or not.
