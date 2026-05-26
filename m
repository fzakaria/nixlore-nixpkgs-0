From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libqmi: 1.38.0 add 121 MiB closure size due to 72 MB unbundled documentation in share/doc
Date: Tue, 26 May 2026 17:54:45 +0000
Message-ID: <524355.c4547126815@nixpkgs.nixlore.dev>
In-Reply-To: <524355@nixpkgs.nixlore.dev>
References: <524355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524355#issuecomment-4547126815
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Looks like there is already a fix in flight:
- https://github.com/NixOS/nixpkgs/pull/524487
