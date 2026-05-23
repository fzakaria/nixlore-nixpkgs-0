From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbase: unbreak
Date: Sat, 23 May 2026 19:09:52 +0000
Message-ID: <523385.c4526289226@nixpkgs.nixlore.dev>
In-Reply-To: <523385@nixpkgs.nixlore.dev>
References: <523385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523385#issuecomment-4526289226
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tbutter are you willing to maintain this package?
> 
> Would also be nice to have a bit of modernization (removing `rec` & set `mainProgram`)

can do. added myself as maintaner and finalAttrs. i would say a single mainProgram doesn't make sense for this package.
