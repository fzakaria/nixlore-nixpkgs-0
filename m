From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelorama: 1.1.5 -> 1.1.8
Date: Tue, 30 Dec 2025 18:22:51 +0000
Message-ID: <475356.c3700126625@nixpkgs.nixlore.dev>
In-Reply-To: <475356@nixpkgs.nixlore.dev>
References: <475356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475356#issuecomment-3700126625
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry I missed that part of your initial request.
Pixelorama relies on godot, and nixpkgs currently only has godot available for Linux.
It looks like there's already an attempt at adding darwin support to godot: https://github.com/NixOS/nixpkgs/pull/420528
