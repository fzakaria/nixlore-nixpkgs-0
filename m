From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Tue, 09 Dec 2025 23:04:04 +0000
Message-ID: <465158.c3634657620@nixpkgs.nixlore.dev>
In-Reply-To: <465158@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#issuecomment-3634657620
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see a darwin job on Hydra so probably it was already failing, looks good!

I think this broke nixpkgs:( https://github.com/NixOS/nixpkgs/pull/467259
Because `nixpkgs-review` fails somewhere in `vimplugin-vim-snipmate`, which is unrelated.
