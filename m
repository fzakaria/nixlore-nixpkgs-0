From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.4.4 -> 1.5.4
Date: Sun, 07 Jun 2026 07:07:37 +0000
Message-ID: <527683.c4641739436@nixpkgs.nixlore.dev>
In-Reply-To: <527683@nixpkgs.nixlore.dev>
References: <527683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527683#issuecomment-4641739436
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code model large on aarch64-darwin appears to be unmaintained according to https://github.com/llvm/llvm-project/issues/51371 (or is it just in the scope of JIT?)

Did enabling it cause any issues when running the application?
