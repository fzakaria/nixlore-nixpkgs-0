From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: Adjust disabled tests on big-endian
Date: Sat, 03 Oct 2026 17:06:10 +0000
Message-ID: <564910.c5971422095@nixpkgs.nixlore.dev>
In-Reply-To: <564910@nixpkgs.nixlore.dev>
References: <564910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564910#issuecomment-5971422095
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a no-op on all other platforms, and it's merely adjusting the already-established list of skipped tests on ppc64, I'm gonna go ahead and just merge this instead of begging for reviews for weeks…
