From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.m68k.newlib
Date: Thu, 15 Jan 2026 00:48:56 +0000
Message-ID: <480211.c3752360278@nixpkgs.nixlore.dev>
In-Reply-To: <480211@nixpkgs.nixlore.dev>
References: <480211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480211#issuecomment-3752360278
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized I didn't label this as "6.topic: cross-compilation"… but based on the way it's failing, I'm guessing it would happen even in a non-cross m68k setup. `pkgsCross` is just the easiest way to show the problem.
