From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Fri, 29 May 2026 15:25:26 +0000
Message-ID: <525519.c4576925129@nixpkgs.nixlore.dev>
In-Reply-To: <525519@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#issuecomment-4576925129
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the partition way might be slower, judging by the stats diff - let me take a look at a speedup.
