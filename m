From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots_0_18: drop
Date: Wed, 13 May 2026 09:24:17 +0000
Message-ID: <519698.c4439389531@nixpkgs.nixlore.dev>
In-Reply-To: <519698@nixpkgs.nixlore.dev>
References: <519698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519698#issuecomment-4439389531
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fork is from 0.18, but they cherry-picked a lot of 0.19 things, and not a lot of 0.20 things, so I'd argue it is closer to 0.19. That said, maybe we should just treat it as its own thing entirely, and inline the dependency list.
