From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "nixos/kernel: Allow controlling modules with attrsets"
Date: Sat, 02 Aug 2025 18:09:42 +0000
Message-ID: <430429.c3146649278@nixpkgs.nixlore.dev>
In-Reply-To: <430429@nixpkgs.nixlore.dev>
References: <430429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430429#issuecomment-3146649278
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Marking this as a draft since in principle we don't need to revert *all* of this, just the explicitly loaded `kernelModules` lists.~~ Done
