From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of aws-lc in Rust crates
Date: Tue, 06 Oct 2026 17:28:03 +0000
Message-ID: <570938.c6021751309@nixpkgs.nixlore.dev>
In-Reply-To: <570938@nixpkgs.nixlore.dev>
References: <570938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570938#issuecomment-6021751309
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note: aws-lc-sys v0.42.0 completely redid the system for using system aws-lc. as far as I know, the `AWS_LC_SYS_USE_SYSTEM=true` env var only works after that point.
