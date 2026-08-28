From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Fri, 28 Aug 2026 18:53:42 +0000
Message-ID: <556047.c5456497206@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#issuecomment-5456497206
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved the merge conflict due to downstream `anytype` update. `anytype` still compiles, no other packages changed, so full `nixpkgs-review` rerun logically not needed.
