From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.3.0 -> 2.4.1
Date: Mon, 07 Sep 2026 21:40:29 +0000
Message-ID: <560668.c5575878561@nixpkgs.nixlore.dev>
In-Reply-To: <560668@nixpkgs.nixlore.dev>
References: <560668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560668#issuecomment-5575878561
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to incorporate it, this commit on top of this PR adds a patch to fix the consul discovery problem, based on the changes they've made upstream in https://git.deuxfleurs.fr/Deuxfleurs/garage/pulls/1473

https://git.midna.dev/forks/nixpkgs/commit/bd38e16d4b2bb9862a63c8527d9a4f1090232e29
