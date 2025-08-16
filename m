From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equicord, equibop: updates
Date: Sat, 16 Aug 2025 12:46:18 +0000
Message-ID: <428217.c3193648917@nixpkgs.nixlore.dev>
In-Reply-To: <428217@nixpkgs.nixlore.dev>
References: <428217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428217#issuecomment-3193648917
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NotAShelf can you also review this?

Just to reiterate, this PR doesn't cause new breakages, the package is broken on master using `withSystemEquicord = true`. Fixing that should go into it's own PR if anyone is willing to do that.
