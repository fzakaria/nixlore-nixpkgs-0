From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove assert on linux
Date: Thu, 24 Jul 2025 11:15:24 +0000
Message-ID: <427219.c3113063826@nixpkgs.nixlore.dev>
In-Reply-To: <427219@nixpkgs.nixlore.dev>
References: <427219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427219#issuecomment-3113063826
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, of course.  `lib.platforms.arm` and `lib.platforms.aarch64` contain also non-Linuxes.
