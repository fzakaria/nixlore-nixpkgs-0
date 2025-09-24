From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.jax (with CUDA)
Date: Wed, 24 Sep 2025 19:36:27 +0000
Message-ID: <445824.c3330385846@nixpkgs.nixlore.dev>
In-Reply-To: <445824@nixpkgs.nixlore.dev>
References: <445824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445824#issuecomment-3330385846
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like nixbuild.net is also running out of memory:
```
LLVM compilation error: Cannot allocate memory
```
