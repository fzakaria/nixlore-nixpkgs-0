From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sun, 10 May 2026 10:18:27 +0000
Message-ID: <506086.c4415040339@nixpkgs.nixlore.dev>
In-Reply-To: <506086@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#issuecomment-4415040339
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Help Wanted: 

I am experiencing Strange a strange CI failure
`stack overflow; max-call-depth exceeded.` even though the last commit barely changed anything about the structure and vgmtrans will happily eval and build on my machine.
