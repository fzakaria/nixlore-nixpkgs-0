From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of system libraries in Rust crates
Date: Thu, 22 Oct 2026 17:17:00 +0000
Message-ID: <570943.c6346776659@nixpkgs.nixlore.dev>
In-Reply-To: <570943@nixpkgs.nixlore.dev>
References: <570943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570943#issuecomment-6346776659
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/issues/576544

Would be great to have rustls automatically replace webpki-roots with the native roots, and fail if webpki-roots is installed anyway.
