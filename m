From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: add patch to support 1024x1024 resolution
Date: Mon, 09 Mar 2026 21:52:55 +0000
Message-ID: <497432.c4027146046@nixpkgs.nixlore.dev>
In-Reply-To: <497432@nixpkgs.nixlore.dev>
References: <497432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497432#issuecomment-4027146046
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could create a upstream PR and then fetchpatch the patch from that MR. The general rules regarding vendoring patches are given in the [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches).
