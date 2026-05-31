From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oshu: init at 2.0.3
Date: Sun, 31 May 2026 07:10:43 +0000
Message-ID: <523713.c4586020343@nixpkgs.nixlore.dev>
In-Reply-To: <523713@nixpkgs.nixlore.dev>
References: <523713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523713#issuecomment-4586020343
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the game supported on Darwin? I could help there!

According to the upstream README, oshu is currently mostly targeted at Linux users, though the author mentions that support for other operating systems depends on volunteers building and testing it. I only tested gameplay on Linux. The package builds successfully on both x86_64-darwin and aarch64-darwin in CI, but I have not tested it on Darwin hardware.
