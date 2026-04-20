From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 30.2 -> 31.0
Date: Mon, 20 Apr 2026 14:58:41 +0000
Message-ID: <511756.c4281914951@nixpkgs.nixlore.dev>
In-Reply-To: <511756@nixpkgs.nixlore.dev>
References: <511756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511756#issuecomment-4281914951
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing `/nix/store/wqb630m2gkn7lfxjbabjp76l640dpf1g-bitcoind-31.0/bin/bitcoind: error while loading shared libraries: libsodium.so.26: cannot open shared object file: No such file or directory` while trying to run the binary on x86_64. Marking this as draft for now.
