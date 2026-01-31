From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sat, 31 Jan 2026 15:51:15 +0000
Message-ID: <481112.c3828743353@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-3828743353
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Appended Signature Secure Boot Support for PowerPC.

Seeing probing for this while GRUB is starting, but I doubt my firmware supports this.

https://github.com/user-attachments/assets/50026003-07ff-42d7-bca7-f4ec22715778

Installer ISO using `grub2_ieee1275` builds & boots as well as 2.12 did on ppc64 hardware. (I messed up some theme-related stuff in installer changes on my end, ignore that)
