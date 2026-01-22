From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 147.0-1 -> 147.0.1-3
Date: Thu, 22 Jan 2026 20:22:21 +0000
Message-ID: <480923.c3786526837@nixpkgs.nixlore.dev>
In-Reply-To: <480923@nixpkgs.nixlore.dev>
References: <480923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480923#issuecomment-3786526837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: I ran out of RAM or it crashed

Maybe [`zramSwap.enable`](https://search.nixos.org/options?channel=unstable&show=zramSwap.enable) with zstd would help?
