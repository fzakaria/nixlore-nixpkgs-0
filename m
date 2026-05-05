From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/coredump: migrate to RFC 42-style settings
Date: Tue, 05 May 2026 16:20:55 +0000
Message-ID: <497098.c4381081274@nixpkgs.nixlore.dev>
In-Reply-To: <497098@nixpkgs.nixlore.dev>
References: <497098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497098#issuecomment-4381081274
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting the OP:

> The old `extraConfig` option is removed via `mkRemovedOptionModule` with a message pointing to the new path.

Quoting #503391:

> 2026-04-27 07:00: All branches: Restrict all breaking changes with the exception of updates to desktop environment

I like the change, but can we please not merge breaking changes after the restriction on breaking changes.
Thanks.
