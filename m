From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: provide interface for supplying game assets
Date: Thu, 08 Oct 2026 21:40:56 +0000
Message-ID: <532473.c6069589528@nixpkgs.nixlore.dev>
In-Reply-To: <532473@nixpkgs.nixlore.dev>
References: <532473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532473#issuecomment-6069589528
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added the gameAssets thing to buildInputs, which hopefully :crossed_fingers:  will stop it from getting garbage collected. Can you try it now and see if it works for you? I don't have the game so I can't really test.
