From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoneminder: security issues =< 1.38.4
Date: Wed, 14 Oct 2026 19:07:51 +0000
Message-ID: <568129.c6176170444@nixpkgs.nixlore.dev>
In-Reply-To: <568129@nixpkgs.nixlore.dev>
References: <568129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568129#issuecomment-6176170444
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/572538 which upgrades ZoneMinder to 1.38.6 in NixOS unstable/26.11.

I'm evaluating whether ZoneMinder 1.36.x in NixOS 25.11 is affected and/or whether 1.36.39 contains fixes for these issues or not.
