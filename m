From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sat, 18 Apr 2026 18:03:53 +0000
Message-ID: <447173.c4274276022@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-4274276022
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reviewed the code of this in depth, the design looks sane to me and the implementation too. I think we can merge this once system 260 lands. I would still would like to test this on real hardware before shipping it, but for this I have to wait systemd 260, correct @r-vdp ?
