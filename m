From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.libpysal:_4.13.0_=E2=86=92_4.14?= =?utf-8?q?.1?=
Date: Wed, 11 Feb 2026 20:09:02 +0000
Message-ID: <489494.c3886838805@nixpkgs.nixlore.dev>
In-Reply-To: <489494@nixpkgs.nixlore.dev>
References: <489494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489494#issuecomment-3886838805
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the reason of `x86_64-darwin` failures ?

arrow-cpp is broken on `x86_64-darwin`: https://hydra.nixos.org/job/nixpkgs/unstable/arrow-cpp.x86_64-darwin
