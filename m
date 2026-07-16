From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 08:24:09 +0000
Message-ID: <541746.c4989729703@nixpkgs.nixlore.dev>
In-Reply-To: <541746@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#issuecomment-4989729703
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review @doronbehar I incorporated all your suggestions. Could you please check again?

When we merge it, I was thinking this is also a good opportunity to backport to stable 26.05, since beets 2.12.0 [incorporates many fixes](https://github.com/beetbox/beets/releases/tag/v2.12.0) that make it more reliable over 2.11.0 (currently on stable). Do you agree?
