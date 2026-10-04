From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Fix broken backup test
Date: Sun, 04 Oct 2026 01:23:13 +0000
Message-ID: <569841.c5975360345@nixpkgs.nixlore.dev>
In-Reply-To: <569841@nixpkgs.nixlore.dev>
References: <569841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569841#issuecomment-5975360345
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I'm aware is **manually** requesting particular NixOS tests from ofBorg.  Or if you have `gitlab: foo` commits, it would try `gitlab.passthru.tests` automatically.
