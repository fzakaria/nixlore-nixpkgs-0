From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: fix single-threaded build & aarch64-darwin build
Date: Sun, 22 Feb 2026 05:46:07 +0000
Message-ID: <481596.c3940231963@nixpkgs.nixlore.dev>
In-Reply-To: <481596@nixpkgs.nixlore.dev>
References: <481596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481596#issuecomment-3940231963
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this seems to work for me.  I'm carrying it on a powerpc64le-linux host, where it compiles and passes self tests.
