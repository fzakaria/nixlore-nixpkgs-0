From: "larsborn" <larsborn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghidra: 12.0.4 -> 12.1.2
Date: Sat, 06 Jun 2026 12:40:18 +0000
Message-ID: <522475.c4638604776@nixpkgs.nixlore.dev>
In-Reply-To: <522475@nixpkgs.nixlore.dev>
References: <522475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522475#issuecomment-4638604776
X-GitHub-Login: larsborn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friendly ping on this one. Upstream has since shipped 12.1.2, and 11.4.2 is still what `nixos-25.11` ends up with. Any plans to rebase this to 12.1.2, or would you welcome help getting it across the line?

Happy to test the build on `nixos-25.11` (x86_64-linux) once the version is bumped, and to do the same for `ghidra-bin` if a separate `-bin`-only PR would be easier to land in the meantime. But full disclosure: NixOS is pretty new to me.
