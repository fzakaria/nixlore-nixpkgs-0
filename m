From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_linux-hardened_6.12.69_=E2=86=92_6.12.74?=
Date: Mon, 04 May 2026 14:43:51 +0000
Message-ID: <496056.c4371978718@nixpkgs.nixlore.dev>
In-Reply-To: <496056@nixpkgs.nixlore.dev>
References: <496056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496056#issuecomment-4371978718
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will `linux-hardened` be bumped to a version with a fix for `CVE-2026-31431`. As far as I can see, for 25.11 the current stable released version still is on `6.12.69` which is vulnerable:

https://search.nixos.org/packages?channel=25.11&query=linux-hardened&show=linuxKernel.kernels.linux_hardened
