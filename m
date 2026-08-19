From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Wed, 19 Aug 2026 18:23:11 +0000
Message-ID: <520383.c5346293019@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-5346293019
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AVX2 issues should be fixed with #547108. Could you test it on the master branch and let me know if it works?
