From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold-unwrapped: fix darwin install phase and tests
Date: Fri, 06 Nov 2026 23:37:46 +0000
Message-ID: <584202.c6698714104@nixpkgs.nixlore.dev>
In-Reply-To: <584202@nixpkgs.nixlore.dev>
References: <584202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584202#issuecomment-6698714104
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GnomedDev can you please confirm that
```
nix build .#mold-unwrapped.tests.run
```
works on your platform?
