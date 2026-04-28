From: "ryanbooker" <ryanbooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: direnv: fails to build
Date: Tue, 28 Apr 2026 23:13:43 +0000
Message-ID: <502464.c4339761503@nixpkgs.nixlore.dev>
In-Reply-To: <502464@nixpkgs.nixlore.dev>
References: <502464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502464#issuecomment-4339761503
X-GitHub-Login: ryanbooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still seeing this (or something related) on `nixos-unstable` on `aarch64-darwin`.

I left it sitting at `(checkPhase): zsh ./test/direnv-test` overnight. Never progressed. Right now it's sitting on `(checkPhase): direnv: export +HELLO`
