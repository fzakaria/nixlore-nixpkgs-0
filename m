From: "poseidon-rises" <poseidon-rises@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Mon, 21 Jul 2025 21:52:20 +0000
Message-ID: <426828.c3099358076@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3099358076
X-GitHub-Login: poseidon-rises
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As i said above, i think it's actually really important to have a usage example. Mainly, i want to encourage module authors making use of this format to not name their options `settings`. 

I personally don't agree with this. `settings` is standard naming for nearly all modules. Just look up settings on your nixos options searcher of choice and you will find thousands of results. I don't see a reason to break this standard for specifically this format.
