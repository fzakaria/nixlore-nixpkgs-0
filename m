From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] geph: 0.2.77 -> 0.2.82
Date: Sun, 24 Aug 2025 10:17:24 +0000
Message-ID: <436423.c3217996972@nixpkgs.nixlore.dev>
In-Reply-To: <436423@nixpkgs.nixlore.dev>
References: <436423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436423#issuecomment-3217996972
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A patch may be required to compile on NixOS 25.05, as the current Rust version is not high enough.
https://github.com/rust-lang/rust/issues/53667
