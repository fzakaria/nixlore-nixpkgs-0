From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonflydb: unpin automake116x
Date: Sun, 13 Sep 2026 16:41:50 +0000
Message-ID: <562910.c5654604951@nixpkgs.nixlore.dev>
In-Reply-To: <562910@nixpkgs.nixlore.dev>
References: <562910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562910#issuecomment-5654604951
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this -- we didn't hit the breakage because at work we're stuck on an ancient nixpkgs until the big Rust/LLVM AVX-512 mess is sorted out.
