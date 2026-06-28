From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Address /nix/store recursive lookup/syscall overhead
Date: Sun, 28 Jun 2026 23:08:21 +0000
Message-ID: <481620.c4827689318@nixpkgs.nixlore.dev>
In-Reply-To: <481620@nixpkgs.nixlore.dev>
References: <481620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481620#issuecomment-4827689318
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw might like experimenting for retriving ground truths, what if program is wrapped/sandboxed with no bloats, like user's envs(Qt plugins etc), fonts are installed in single directory etc, then startup time etc.
