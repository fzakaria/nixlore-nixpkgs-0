From: "CommandMC" <CommandMC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Tue, 12 Aug 2025 12:20:43 +0000
Message-ID: <432183.c3179093168@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#issuecomment-3179093168
X-GitHub-Login: CommandMC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely not how you (intend to) do things in Nix land, but it'd be possible to just keep the binaries Heroic ships instead of building them yourself. FWIW this is how basically every other Linux package of Heroic works
