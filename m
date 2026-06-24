From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.scipy
Date: Wed, 24 Jun 2026 05:29:11 +0000
Message-ID: <533557.c4786179858@nixpkgs.nixlore.dev>
In-Reply-To: <533557@nixpkgs.nixlore.dev>
References: <533557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533557#issuecomment-4786179858
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is skylake?

`gcc.m{arch,tune} = "skylake";`

https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html#index-march-13
> - ‘skylake’
> Intel Skylake CPU with 64-bit extensions, MMX, SSE, SSE2, SSE3, SSSE3, SSE4.1, SSE4.2, POPCNT, CX16, SAHF, FXSR, AVX, XSAVE, PCLMUL, FSGSBASE, RDRND, F16C, AVX2, BMI, BMI2, LZCNT, FMA, MOVBE, HLE, RDSEED, ADCX, PREFETCHW, AES, CLFLUSHOPT, XSAVEC, XSAVES and SGX instruction set support.
