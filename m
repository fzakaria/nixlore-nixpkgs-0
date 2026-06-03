From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Wed, 03 Jun 2026 18:39:53 +0000
Message-ID: <519796.c4615628208@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-4615628208
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply, I've seen the hurdle.

Actually I have been using a similar patch, but what irritated me was Oh My Pi which also requires Bun 1.3.14.

Fortunately I discovered https://github.com/numtide/llm-agents.nix, they seem to bypass Nixpkgs Bun entirely.
