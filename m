From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix rust-gdb, rust-gdbgui and rust-lldb on cross compilers
Date: Mon, 08 Sep 2025 17:19:02 +0000
Message-ID: <440482.c3267224485@nixpkgs.nixlore.dev>
In-Reply-To: <440482@nixpkgs.nixlore.dev>
References: <440482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440482#issuecomment-3267224485
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So they look up the sysroot relative to `argv[0]` or something?
