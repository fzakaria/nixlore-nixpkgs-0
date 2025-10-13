From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2509.1 -> 2510
Date: Mon, 13 Oct 2025 00:02:49 +0000
Message-ID: <450537.c3395487202@nixpkgs.nixlore.dev>
In-Reply-To: <450537@nixpkgs.nixlore.dev>
References: <450537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450537#issuecomment-3395487202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly it doesn't fail if tests are turned off (needed on 16k systems). Pinning LLVM now is fine but we'll need to make sure to resolve this at some point.
