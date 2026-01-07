From: "MrIngelborn" <MrIngelborn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libmspub
Date: Wed, 07 Jan 2026 10:10:11 +0000
Message-ID: <475540.c3718169467@nixpkgs.nixlore.dev>
In-Reply-To: <475540@nixpkgs.nixlore.dev>
References: <475540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475540#issuecomment-3718169467
X-GitHub-Login: MrIngelborn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch has a patch that could be applied. Seems probable that it would be sufficient to solve the problem
https://gitlab.archlinux.org/archlinux/packaging/packages/libmspub/-/blob/main/includes.patch?ref_type=heads
