From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.infrahub-sdk: init at 1.23.1
Date: Sat, 26 Sep 2026 18:35:33 +0000
Message-ID: <558131.c5848799251@nixpkgs.nixlore.dev>
In-Reply-To: <558131@nixpkgs.nixlore.dev>
References: <558131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558131#issuecomment-5848799251
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added tests, skipped integration tests as they require docker containers, and some tests that depend on ariadne-codegen Dont know if it makes more sense to wait with merging this until ariadne-codegen is merged?

Feel free to cherry pick this commit into this pr, once it's merged a rebase with origin/master will remove the cherry-picked commit again.
