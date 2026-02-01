From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-init: do not use chroot to resolve path in another root
Date: Sun, 01 Feb 2026 12:10:50 +0000
Message-ID: <485656.c3830959668@nixpkgs.nixlore.dev>
In-Reply-To: <485656@nixpkgs.nixlore.dev>
References: <485656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485656#issuecomment-3830959668
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we want to rename the `chroot-realpath` binary, since it doesn't actually do a chroot anymore now? Or maybe it's not worth the trouble and we just keep the old name.

Done
