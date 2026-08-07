From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust_1_97: build against LLVM 22
Date: Fri, 07 Aug 2026 10:16:30 +0000
Message-ID: <544495.c5215747587@nixpkgs.nixlore.dev>
In-Reply-To: <544495@nixpkgs.nixlore.dev>
References: <544495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544495#issuecomment-5215747587
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I also agree with @winterqt that just bumping the default LLVM to v22 would mean this PR could just get closed. However, it seems to me that this PR might be a fairly safe merge that resolves an immediate problem, while #524570 looks like it still needs some more work before it'll be ready to merge.
