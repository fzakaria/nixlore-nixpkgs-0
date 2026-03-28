From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-backgroundremoval: 1.1.13 -> 1.3.7
Date: Sat, 28 Mar 2026 21:02:41 +0000
Message-ID: <502950.c4148808297@nixpkgs.nixlore.dev>
In-Reply-To: <502950@nixpkgs.nixlore.dev>
References: <502950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502950#issuecomment-4148808297
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @SuperSandro2000! Applied your suggestions:
- Squashed the two commits into one
- Switched from `rev` to `tag` in fetchFromGitHub
