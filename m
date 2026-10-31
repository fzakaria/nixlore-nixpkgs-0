From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 31 Oct 2026 15:31:16 +0000
Message-ID: <580697.c6545428933@nixpkgs.nixlore.dev>
In-Reply-To: <580697@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#issuecomment-6545428933
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a report of it building on `x86_64-linux`, I think the hash change was caused by the switch to gitMinimal

I also added platforms to the meta, I currently don't have access to `x86_64-darwin` and there's no official binaries for that platform so I'm unsure - will add later on if I test it

ready for further review/merging again
