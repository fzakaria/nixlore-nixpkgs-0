From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-initrd: skip activation when init= is not a NixOS system
Date: Tue, 16 Jun 2026 09:57:03 +0000
Message-ID: <532008.r4505217086@nixpkgs.nixlore.dev>
In-Reply-To: <532008@nixpkgs.nixlore.dev>
References: <532008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532008#pullrequestreview-4505217086
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a commit to do the same for the `nixos-init` code path.
LGTM now, I'll test it on my machines and give others some time to review, but I think this is good to be merged.
