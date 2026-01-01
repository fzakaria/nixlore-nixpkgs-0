From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tk-8_5
Date: Thu, 01 Jan 2026 07:30:14 +0000
Message-ID: <475805.c3703368286@nixpkgs.nixlore.dev>
In-Reply-To: <475805@nixpkgs.nixlore.dev>
References: <475805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475805#issuecomment-3703368286
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tcltk/tk/commit/c874169e0a0bc27bc9dd922d63b17afe02eb6ff7.patch?full_index=1
this patch might be useful, but we can't just apply it since the upstream has changed a lot and some hunks has conflicts.
