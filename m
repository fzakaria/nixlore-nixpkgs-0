From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] musl: patch known vulnerabilities
Date: Wed, 05 Aug 2026 05:10:04 +0000
Message-ID: <546309.c5187804382@nixpkgs.nixlore.dev>
In-Reply-To: <546309@nixpkgs.nixlore.dev>
References: <546309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546309#issuecomment-5187804382
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why pull from mailing-list and not from their git?  I'd expect fetchurl from https://git.musl-libc.org/cgit/musl/patch/?id=67219f0130ec7c876ac0b299046460fad31caabf for example.

That way it would be more clear that the changes have been accepted upstream.
