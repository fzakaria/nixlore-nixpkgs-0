From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: 3.2.2 -> 3.2.3
Date: Mon, 25 May 2026 16:43:37 +0000
Message-ID: <524039.c4535786997@nixpkgs.nixlore.dev>
In-Reply-To: <524039@nixpkgs.nixlore.dev>
References: <524039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524039#issuecomment-4535786997
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux runner experienced unknown error when removing `.git` for Git submodule. This could be successfully built on my local machine, yet for now (GHC 9.10) the codegen is unreproducible :confused:
