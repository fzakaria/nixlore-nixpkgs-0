From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Thu, 12 Feb 2026 03:34:49 +0000
Message-ID: <485380.c3888485726@nixpkgs.nixlore.dev>
In-Reply-To: <485380@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#issuecomment-3888485726
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`swift repl` errors out:

`/nix/store/50vwq2s4k233n5a079hvzck1da6fy2qc-swift-5.10.1/bin/lldb: error while loading shared libraries: libncursesw.so.6: cannot open shared object file: No such file or directory`
