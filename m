From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix rust-gdb, rust-gdbgui and rust-lldb on cross compilers
Date: Mon, 08 Sep 2025 17:26:10 +0000
Message-ID: <440482.c3267243514@nixpkgs.nixlore.dev>
In-Reply-To: <440482@nixpkgs.nixlore.dev>
References: <440482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440482#issuecomment-3267243514
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you feel about linking the whole directory vs. linking just executables we've tested?  I'm wondering what's more desirable if they add a new executable that needs work.
