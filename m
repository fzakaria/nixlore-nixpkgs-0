From: "nilo85" <nilo85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgmatic: add support for ZFS, BTRFS and LVM snapshots
Date: Thu, 08 Jan 2026 18:58:22 +0000
Message-ID: <430453.c3725228831@nixpkgs.nixlore.dev>
In-Reply-To: <430453@nixpkgs.nixlore.dev>
References: <430453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430453#issuecomment-3725228831
X-GitHub-Login: nilo85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to test the btrfs / lvm side of this before marking it ready but haven't found the time.
> 
> Is your use case also with ZFS?

Yes. ZFS. I applied the outside stuff you mentioned in the issue that gave birth to this and that works ❤️ but guess it would be nice to not have extra hacks when not needed :)
