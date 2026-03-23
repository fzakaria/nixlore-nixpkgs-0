From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode: 1.2.27 -> 1.3.0
Date: Mon, 23 Mar 2026 15:09:14 +0000
Message-ID: <502491.c4111359544@nixpkgs.nixlore.dev>
In-Reply-To: <502491@nixpkgs.nixlore.dev>
References: <502491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502491#issuecomment-4111359544
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj we had that issue before and just marked the package as broken for `x86_64-darwin`. Updating bun fixed the issue - maybe #501259 will help resolve that.
