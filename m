From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: fix build on musl
Date: Tue, 02 Jun 2026 15:42:21 +0000
Message-ID: <527130.c4604100549@nixpkgs.nixlore.dev>
In-Reply-To: <527130@nixpkgs.nixlore.dev>
References: <527130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527130#issuecomment-4604100549
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make sense to do this unconditionally for all Linux platforms? Or is there some reason to *not* do this for glibc?
