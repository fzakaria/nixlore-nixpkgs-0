From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: expand-response-params (on riscv64-linux)
Date: Sat, 23 May 2026 01:42:07 +0000
Message-ID: <519932.c4523773486@nixpkgs.nixlore.dev>
In-Reply-To: <519932@nixpkgs.nixlore.dev>
References: <519932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519932#issuecomment-4523773486
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A binary cache shouldn't fix this, it's a build error. If the binary cache has a built derivation, it's doing something wrong. Or I'm misunderstanding something, in which case a link to the relevant documentation would be much appreciated.
