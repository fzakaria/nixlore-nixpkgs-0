From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mim-solvers: 0.1.0 -> 0.1.1
Date: Mon, 22 Sep 2025 23:10:51 +0000
Message-ID: <445351.r3255508079@nixpkgs.nixlore.dev>
In-Reply-To: <445351@nixpkgs.nixlore.dev>
References: <445351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445351#pullrequestreview-3255508079
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why the bot missed that. Maybe we need to add `passthru.updateScript = nix-update-script { };` ?
