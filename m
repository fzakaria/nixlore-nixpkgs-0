From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: 1.2 -> 1.3
Date: Tue, 30 Jun 2026 21:15:28 +0000
Message-ID: <536845.c4847982355@nixpkgs.nixlore.dev>
In-Reply-To: <536845@nixpkgs.nixlore.dev>
References: <536845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536845#issuecomment-4847982355
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I wasn't quite ready for this to be merged since I found the `xeus-cling` breakage.

Could you look at https://github.com/NixOS/nixpkgs/pull/537184 as well @pbsds? That one is the followup to remove the broken `xeus-cling` and add the modern replacement, `xeus-cpp`.
