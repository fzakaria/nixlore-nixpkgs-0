From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] linux_7_0: init at 7.0
Date: Fri, 17 Apr 2026 12:32:37 +0000
Message-ID: <509596.c4267999938@nixpkgs.nixlore.dev>
In-Reply-To: <509596@nixpkgs.nixlore.dev>
References: <509596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509596#issuecomment-4267999938
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it seems unlikely to be related to bcachefs.

It's probably missing backport of https://github.com/NixOS/nixpkgs/pull/498782
