From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghost-complete: 0.9.1 -> 0.16.0
Date: Tue, 26 May 2026 18:43:20 +0000
Message-ID: <524333.c4547505406@nixpkgs.nixlore.dev>
In-Reply-To: <524333@nixpkgs.nixlore.dev>
References: <524333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524333#issuecomment-4547505406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We must remove the linker settings here https://github.com/StanMarek/ghost-complete/blob/master/.cargo/config.toml#L22
