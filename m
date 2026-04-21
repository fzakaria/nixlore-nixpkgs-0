From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: fails to launch on aarch64-linux
Date: Tue, 21 Apr 2026 07:11:15 +0000
Message-ID: <511755.c4286577925@nixpkgs.nixlore.dev>
In-Reply-To: <511755@nixpkgs.nixlore.dev>
References: <511755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511755#issuecomment-4286577925
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing you can do to troubleshoot is checkout nixpkgs and [git bisect](https://git-scm.com/docs/git-bisect) to find the exact commit where it stopped working.
