From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamplsolver: fix build on aarch64-darwin
Date: Sun, 16 Nov 2025 16:23:22 +0000
Message-ID: <462284.c3538919377@nixpkgs.nixlore.dev>
In-Reply-To: <462284@nixpkgs.nixlore.dev>
References: <462284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462284#issuecomment-3538919377
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though it is not failing on x86_64-darwin accroding to hydra-check, it does no harm if we apply the same LD_Flags for x86_64-darwin?
