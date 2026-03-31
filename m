From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 12.0.2 -> 12.0.4
Date: Tue, 31 Mar 2026 19:22:45 +0000
Message-ID: <502853.c4164913207@nixpkgs.nixlore.dev>
In-Reply-To: <502853@nixpkgs.nixlore.dev>
References: <502853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502853#issuecomment-4164913207
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which maybe are just remaining usages from when the binary release was the only one available?

Sounds like it to me. In that case we shouldn't just yoink the package, but add a deprecated warning first (if possible).
