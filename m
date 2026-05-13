From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Wed, 13 May 2026 14:28:57 +0000
Message-ID: <519733.c4442039074@nixpkgs.nixlore.dev>
In-Reply-To: <519733@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#issuecomment-4442039074
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we know for sure that there were none in nixpkgs that were pulling the package from vimPlugins while doing so. And only 1 referencing it at all.

If I were to symlink, what method should I add the command with?

Should I use a phase? what kind of hook?
