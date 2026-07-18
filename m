From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Sat, 18 Jul 2026 16:24:08 +0000
Message-ID: <543008.c5011995148@nixpkgs.nixlore.dev>
In-Reply-To: <543008@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#issuecomment-5011995148
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK yep, turns out we're good 🥳

The bug was fixed by git/git@7a4bd1b836c7437dfb8ff3650096750b98a6b3e4, which was released in Git 2.53, so the Git 2.54 currently in Nixpkgs works great! I also did samestep/npc#44 upstream.
