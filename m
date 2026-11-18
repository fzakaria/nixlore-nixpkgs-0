From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.9.1 -> 0.9.3
Date: Wed, 18 Nov 2026 14:05:26 +0000
Message-ID: <582489.c6980893560@nixpkgs.nixlore.dev>
In-Reply-To: <582489@nixpkgs.nixlore.dev>
References: <582489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582489#issuecomment-6980893560
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to build this on current master with system aws-lc, zstd and pkg-config on a 128GB system and it still OOMd compiling quickwit-serve.
