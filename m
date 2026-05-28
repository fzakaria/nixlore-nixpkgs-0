From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx: make nginx more configurable with new options
Date: Thu, 28 May 2026 13:51:40 +0000
Message-ID: <525211.r4381533964@nixpkgs.nixlore.dev>
In-Reply-To: <525211@nixpkgs.nixlore.dev>
References: <525211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525211#pullrequestreview-4381533964
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using this service actively so I will not merge this and I won't delve into discussions about this, but besides the CI failure, there's an obvious issue here: Each new option should be added in a new commit, with a commit message explaining the motivation for it.
