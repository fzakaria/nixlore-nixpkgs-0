From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix build for x86_64-linux
Date: Fri, 22 May 2026 10:31:31 +0000
Message-ID: <522768.c4517894229@nixpkgs.nixlore.dev>
In-Reply-To: <522768@nixpkgs.nixlore.dev>
References: <522768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522768#issuecomment-4517894229
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, I guess this fixes termite build, though I am not sure we want this as upstream is quite dead. If this is acceptable, I guess this pr. is better.

Whoever reads this should consider removing pr. #522784 and obviously vice versa
