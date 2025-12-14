From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustup
Date: Sun, 14 Dec 2025 06:25:45 +0000
Message-ID: <470496.c3650316156@nixpkgs.nixlore.dev>
In-Reply-To: <470496@nixpkgs.nixlore.dev>
References: <470496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470496#issuecomment-3650316156
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also built successfully locally for me. I think the spurious failure on Hydra could be https://github.com/rust-lang/rustup/pull/4372, fixed in the upcoming release.
