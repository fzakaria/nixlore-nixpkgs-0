From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: make libgnutls-dane optional
Date: Thu, 10 Dec 2026 07:46:13 +0000
Message-ID: <600029.c7579057082@nixpkgs.nixlore.dev>
In-Reply-To: <600029@nixpkgs.nixlore.dev>
References: <600029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600029#issuecomment-7579057082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be interesting to know how bug a rebuild `unbound` is after this change, but I don't immediately see a trivial way of finding out.  (after this merges to `staging`, we can open a test PR to get an estimate from CI)
