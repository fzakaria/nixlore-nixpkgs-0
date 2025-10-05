From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docutils: fix source not fetchable from the UK
Date: Sun, 05 Oct 2025 17:15:19 +0000
Message-ID: <448906.c3369194808@nixpkgs.nixlore.dev>
In-Reply-To: <448906@nixpkgs.nixlore.dev>
References: <448906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448906#issuecomment-3369194808
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @acid-bong , I was trying to rebase but pulling the upstream repo takes a lot of time (even with `shallow-since`).

Anyway, apparently `docutils` has already been fixed by https://github.com/NixOS/nixpkgs/commit/de056b7fccc0d207fb628feefb2f23c585aae849 so my PR is actually not useful any more and I'm going to close it.
