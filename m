From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: crashes with SIGILL on CPUs without AVX-512 (built with -march=native)
Date: Tue, 24 Nov 2026 22:51:58 +0000
Message-ID: <592645.c7146735126@nixpkgs.nixlore.dev>
In-Reply-To: <592645@nixpkgs.nixlore.dev>
References: <592645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592645#issuecomment-7146735126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why isn't this caught by `NIX_ENFORCE_NO_NATIVE`?
