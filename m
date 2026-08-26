From: "Summanis" <Summanis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Wed, 26 Aug 2026 13:04:50 +0000
Message-ID: <535735.c5425723376@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5425723376
X-GitHub-Login: Summanis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a minimum, could a branch with this be cached so more people, specifically those without the hardware for a full stdenv rebuild, have a chance to test it? I know staging is traditionally the choice for that role, but if there's debate as to whether its ready for that, why not give it it's own branch?
