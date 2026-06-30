From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 15:42:03 +0000
Message-ID: <537075.c4845343725@nixpkgs.nixlore.dev>
In-Reply-To: <537075@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#issuecomment-4845343725
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Rebuild: linux 53966, darwin 38790
> 
> This PR rebuilds most packages, and most packages have rebuilt in the current `staging-next`, so unless this fix is very urgent, this should target `staging`.

Yeah, but this PR fixes some critical CVEs so I would say that this should be available very soon after the merge.
