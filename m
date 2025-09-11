From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock, i3status: enable separateDebugInfo (for symbols/sources in gdb)
Date: Thu, 11 Sep 2025 18:35:15 +0000
Message-ID: <440916.c3282194362@nixpkgs.nixlore.dev>
In-Reply-To: <440916@nixpkgs.nixlore.dev>
References: <440916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440916#issuecomment-3282194362
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider the impact on the cache if we were to for example enable debug outputs treewide. What I'm asking for is the motivation to enable debugging outputs on these two packages in particular
