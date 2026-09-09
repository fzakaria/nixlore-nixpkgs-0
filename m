From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/grub: fix the EFI tests on aarch64 and read the menu as linear text
Date: Wed, 09 Sep 2026 07:13:52 +0000
Message-ID: <557215.c5597775779@nixpkgs.nixlore.dev>
In-Reply-To: <557215@nixpkgs.nixlore.dev>
References: <557215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557215#issuecomment-5597775779
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find most comments unnecessary. However, the comment changes around the serial stuff should be kept for the next soul who works on the tests.

These commits are easily squashable, with the commit message body being a summary of the oversights in the test suite.
