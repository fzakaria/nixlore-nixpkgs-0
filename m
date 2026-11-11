From: "yazeed" <yazeed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proc-cli: init at 2.4.0
Date: Wed, 11 Nov 2026 18:21:48 +0000
Message-ID: <581248.c6803857296@nixpkgs.nixlore.dev>
In-Reply-To: <581248@nixpkgs.nixlore.dev>
References: <581248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581248#issuecomment-6803857296
X-GitHub-Login: yazeed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 2.4.0 (released 2026-11-11): new `hash` and `cargoHash`, nothing else in the expression changed. Built with the whole test suite in the sandbox on aarch64-linux, x86_64-linux and aarch64-darwin (`sandbox = relaxed`), and `nixfmt --check` passes. Still the two commits, `maintainers: add yazeed` and `proc-cli: init at 2.4.0`.
