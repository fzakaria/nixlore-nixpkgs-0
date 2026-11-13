From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libmt32emu: 2.8.0 -> 2.8.2
Date: Fri, 13 Nov 2026 22:58:03 +0000
Message-ID: <587878.c6867024650@nixpkgs.nixlore.dev>
In-Reply-To: <587878@nixpkgs.nixlore.dev>
References: <587878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587878#issuecomment-6867024650
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #583720

Bump that fixes the CVE is #584398. Needs this bump first (plus backport of #531222). My local checkout is messy rn, doing a big bisection…
