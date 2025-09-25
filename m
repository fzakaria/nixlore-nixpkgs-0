From: "rbpdt" <rbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Thu, 25 Sep 2025 17:58:11 +0000
Message-ID: <446105.c3335272137@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3335272137
X-GitHub-Login: rbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair. I don't have access to an Apple Silicon device or AMD GPU machine, but I'm happy to make it conditional on x86 + not ROCm for now. Happy to go with a different approach if you have any ideas?
