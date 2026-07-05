From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdp-tools: strip debug info from test binaries
Date: Sun, 05 Jul 2026 07:47:47 +0000
Message-ID: <538590.r4630944532@nixpkgs.nixlore.dev>
In-Reply-To: <538590@nixpkgs.nixlore.dev>
References: <538590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538590#pullrequestreview-4630944532
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I also considered removing the examples, but they're not huge and they're in output which shouldn't remain in closures.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
