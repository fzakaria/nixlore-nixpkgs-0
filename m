From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create fetcher `fetchFromCodeberg`
Date: Fri, 23 Jan 2026 04:23:52 +0000
Message-ID: <482855.c3788146370@nixpkgs.nixlore.dev>
In-Reply-To: <482855@nixpkgs.nixlore.dev>
References: <482855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482855#issuecomment-3788146370
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's perhaps an argument to be made that we should have aliases like `fetchFromForgejo` and `fetchFromCodeberg` that both point to `fetchFromGitea` (and the latter overrides `domain`)
