From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux_6_12: 6.12.93 -> 6.12.94"
Date: Mon, 22 Jun 2026 10:22:44 +0000
Message-ID: <534203.c4767281185@nixpkgs.nixlore.dev>
In-Reply-To: <534203@nixpkgs.nixlore.dev>
References: <534203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534203#issuecomment-4767281185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that this fixes `nixosTests.proxy` on aarch64-linux.
