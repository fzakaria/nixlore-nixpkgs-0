From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "protobuf: 32.1 -> 33.0"
Date: Sun, 23 Nov 2025 15:39:37 +0000
Message-ID: <462737.c3568088865@nixpkgs.nixlore.dev>
In-Reply-To: <462737@nixpkgs.nixlore.dev>
References: <462737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462737#issuecomment-3568088865
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the testing command which you provided just prints the version of `python3.pkgs.protobuf`.  That one got upgraded to (6.)33 in PR #459656
