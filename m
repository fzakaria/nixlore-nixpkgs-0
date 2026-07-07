From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: run tests in debug profile
Date: Tue, 07 Jul 2026 15:05:20 +0000
Message-ID: <528878.c4905264262@nixpkgs.nixlore.dev>
In-Reply-To: <528878@nixpkgs.nixlore.dev>
References: <528878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528878#issuecomment-4905264262
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To close this off, the 1.7.1 build was successful on both [aarch64](https://hydra.nixos.org/build/334125869) and [x86-64](https://hydra.nixos.org/build/334125870).  The former took 1h2m and the latter 47m, so we're hopefully well within the timeout threshold now.
