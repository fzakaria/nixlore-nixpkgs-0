From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: add missing libcap-text-verifier
Date: Mon, 10 Aug 2026 05:25:57 +0000
Message-ID: <551008.c5236239948@nixpkgs.nixlore.dev>
In-Reply-To: <551008@nixpkgs.nixlore.dev>
References: <551008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551008#issuecomment-5236239948
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `nixosTests.installer.simple` for me when combined with e.g. revert of PR https://github.com/NixOS/nixpkgs/pull/550059
