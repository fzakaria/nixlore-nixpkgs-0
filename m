From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix build on clang
Date: Tue, 03 Feb 2026 17:14:23 +0000
Message-ID: <486335.c3842585729@nixpkgs.nixlore.dev>
In-Reply-To: <486335@nixpkgs.nixlore.dev>
References: <486335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486335#issuecomment-3842585729
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll trust your judgement here as you were the one that introduced the change to `--enable-werror`—hopefully this will likely lead to fewer spurious breakages in the future.
