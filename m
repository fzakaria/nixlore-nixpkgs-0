From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OpenRCT2: Allow Overriding Asset Sources
Date: Wed, 03 Jun 2026 13:05:55 +0000
Message-ID: <527361.c4612609206@nixpkgs.nixlore.dev>
In-Reply-To: <527361@nixpkgs.nixlore.dev>
References: <527361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527361#issuecomment-4612609206
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm used to trying to keep every PR to a single squashed commit, so I forgot to separate them out here. I've went ahead and split it up now. I also put the `verifyAssets` change into its own commit, since it can be applied on its own technically, so it makes sense to treat it as its own "logical unit".
