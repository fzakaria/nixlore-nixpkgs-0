From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: open helper sandbox for per-service u2f and yubico
Date: Wed, 11 Nov 2026 11:36:36 +0000
Message-ID: <585509.c6794758904@nixpkgs.nixlore.dev>
In-Reply-To: <585509@nixpkgs.nixlore.dev>
References: <585509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585509#issuecomment-6794758904
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimward 
Only configs that opt polkit-1 out change behavior, added a release note for them.
Since this only matters when upgrading, I left the option descriptions as they are.
