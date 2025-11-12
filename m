From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.127 -> 2.4.128
Date: Wed, 12 Nov 2025 20:12:37 +0000
Message-ID: <458944.c3523727269@nixpkgs.nixlore.dev>
In-Reply-To: <458944@nixpkgs.nixlore.dev>
References: <458944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458944#issuecomment-3523727269
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Versions 2.4.126 and 2.4.127 contain an ABI breakage in libdrm_amdgpu.
>
> Depending on which Mesa version or commit you use, you may see stack
smashing resulting in crashes of AMD Mesa drivers. It's recommended to never package versions 2.4.126 and 2.4.127.

ohno :scream:
