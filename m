From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: make rootcint and genreflex available again
Date: Wed, 22 Oct 2025 16:25:29 +0000
Message-ID: <437927.c3433229434@nixpkgs.nixlore.dev>
In-Reply-To: <437927@nixpkgs.nixlore.dev>
References: <437927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437927#issuecomment-3433229434
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl, the upstream commit to ROOT was now merged. Locally, I can build `applgrid`, `apfelgrid`, and `xfitter` again with this PR, which also includes the required minimum CMake version patch to `xfitter`.

Is this PR okay for you now? Thanks for reviewing!
