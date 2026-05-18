From: "wwmoraes" <wwmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8127: init at 11.015.00
Date: Mon, 18 May 2026 15:07:44 +0000
Message-ID: <520140.c4478999304@nixpkgs.nixlore.dev>
In-Reply-To: <520140@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140#issuecomment-4478999304
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any plan to submit this upstream? Or will this be yet anothert downstream module we'll end up with?

Here's the [upstream commit](https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git/commit/?id=f24f7b2f3af9e008ded20f804d7829ee2efd43f2), apparently part of the 6.16 kernel. A "fresh" NixOS 25.11 ISO (25.11.10684.8fd9daa3db09) is on kernel 6.12 LTS (6.12.87 more precisely) still.
