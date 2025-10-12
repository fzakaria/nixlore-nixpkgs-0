From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Sun, 12 Oct 2025 04:09:32 +0000
Message-ID: <429821.c3393906198@nixpkgs.nixlore.dev>
In-Reply-To: <429821@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#issuecomment-3393906198
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, how are you testing this PR? Back in March when I had started packaging flash-attention I was trying to train a model which used it so I was testing it with that -- mostly making sure that number (of iterations) get bigger (per second).
