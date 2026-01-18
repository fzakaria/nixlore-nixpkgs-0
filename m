From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: Add mkfs.btrfs to initrd
Date: Sun, 18 Jan 2026 07:02:36 +0000
Message-ID: <478318.c3764994222@nixpkgs.nixlore.dev>
In-Reply-To: <478318@nixpkgs.nixlore.dev>
References: <478318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478318#issuecomment-3764994222
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having an option to do this might be useful indeed, but I don't think we want to increase initrd size when the tool won't be used.
