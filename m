From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Fri, 01 May 2026 13:42:35 +0000
Message-ID: <510339.c4359558999@nixpkgs.nixlore.dev>
In-Reply-To: <510339@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339#issuecomment-4359558999
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks the build of `mcp-nixos`

This should be fixed in #511658. and @squat, the aforementioned PR also bumps `fastmcp`, but only to `3.2.3`, and it introduces a merge conflict with this PR. Can you clean this up a bit?
