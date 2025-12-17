From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Wed, 17 Dec 2025 23:49:14 +0000
Message-ID: <470774.c3667619409@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3667619409
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do those FODs use fallback `urls` or mirrors? Maybe https://github.com/NixOS/nixpkgs/pull/470643 not being fully effective is related 🤔 

Either way, if the primary URLs are 404ing then they probably need fixing, I assume.
