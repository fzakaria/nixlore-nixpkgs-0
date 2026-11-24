From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Fix building for powerpc64[le]-linux
Date: Tue, 24 Nov 2026 03:38:03 +0000
Message-ID: <587397.c7121278465@nixpkgs.nixlore.dev>
In-Reply-To: <587397@nixpkgs.nixlore.dev>
References: <587397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587397#issuecomment-7121278465
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I reported on the libbpf update PR before seeing this, but FWIW the patches made it to all maintained stable kernels, so this patch can likely be dropped once nixpkgs pick 6.18.65 and other releases made yesterday)

EDIT: actually that libbpf thing was another problem and I spoke too fast, sorry for the noise - this is unrelated and I can't judge.
