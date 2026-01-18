From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Sun, 18 Jan 2026 15:41:20 +0000
Message-ID: <478074.c3765420900@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#issuecomment-3765420900
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Input from "hexa" on Matrix: This will break pretix-banktool, cf. https://github.com/pretix/pretix-banktool/blob/0ba22e16e40a15139c271513e756a075ff207490/pyproject.toml#L21.  I created an upstream issue to track this: https://github.com/pretix/pretix-banktool/issues/13
