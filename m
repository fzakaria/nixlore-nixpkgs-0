From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atuin (aarch64-linux)
Date: Sun, 25 Oct 2026 12:43:14 +0000
Message-ID: <578686.c6397784278@nixpkgs.nixlore.dev>
In-Reply-To: <578686@nixpkgs.nixlore.dev>
References: <578686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578686#issuecomment-6397784278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, maybe we should just disable crates/atuin-daemon/tests/concurrency.rs outright?
