From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.20.4 -> 4.22.0
Date: Tue, 04 Aug 2026 06:28:55 +0000
Message-ID: <471250.c5175412027@nixpkgs.nixlore.dev>
In-Reply-To: <471250@nixpkgs.nixlore.dev>
References: <471250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471250#issuecomment-5175412027
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fifth time's the charm. I'm still not entirely convinced that oxenstored is behaving, but worst case scenario Xen will just silently use the cxenstored. This should be good to go.
