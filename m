From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.03 -> 26.06
Date: Sat, 04 Jul 2026 14:00:13 +0000
Message-ID: <536269.c4882298428@nixpkgs.nixlore.dev>
In-Reply-To: <536269@nixpkgs.nixlore.dev>
References: <536269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536269#issuecomment-4882298428
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test incus

(UPDATE: I thought the incus tests relied on coreboot/seabios, but they actually rely on seabios-qemu, which doesn't seem to use coreboot at all.)
