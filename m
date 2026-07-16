From: "bernelius" <bernelius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] recyclarr: fix dotnetBuild and dotnetInstall race conditions by building single output
Date: Thu, 16 Jul 2026 19:33:36 +0000
Message-ID: <540119.c4995836500@nixpkgs.nixlore.dev>
In-Reply-To: <540119@nixpkgs.nixlore.dev>
References: <540119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540119#issuecomment-4995836500
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the empty line and changed the title of the PR. I'm without proper internet for another week so I cannot do the force push since it would require me to clone nixpkgs with my limited data plan. Could you do a squash merge maybe? The only CI failing right now is the commit message lint, which could be fixed by squashing and using the new title as the commit message.
