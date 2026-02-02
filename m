From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Mon, 02 Feb 2026 13:05:08 +0000
Message-ID: <485220.c3835005119@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-3835005119
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My colleague tested on a x86_64-linux machine. He tested less combinations, but he did not see any issue.

`{25.05,unstable} ovmf + unstable qemu + kvm` were both fine
