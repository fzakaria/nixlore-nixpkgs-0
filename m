From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: programs embedding CA certificates
Date: Tue, 20 Oct 2026 18:42:56 +0000
Message-ID: <576475.c6298469119@nixpkgs.nixlore.dev>
In-Reply-To: <576475@nixpkgs.nixlore.dev>
References: <576475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576475#issuecomment-6298469119
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah probably. This is more than just Rust though and should be something like `no-broken-symlinks` that checks that the derivation doesn't have anything in it
