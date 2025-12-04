From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-llvm-cov
Date: Thu, 04 Dec 2025 21:05:13 +0000
Message-ID: <467882.c3614316342@nixpkgs.nixlore.dev>
In-Reply-To: <467882@nixpkgs.nixlore.dev>
References: <467882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467882#issuecomment-3614316342
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 25.11 is simply missing the changes from https://github.com/NixOS/nixpkgs/pull/464928 which fixes this.
