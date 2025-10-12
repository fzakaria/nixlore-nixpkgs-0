From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Sun, 12 Oct 2025 02:49:58 +0000
Message-ID: <449880.c3393863987@nixpkgs.nixlore.dev>
In-Reply-To: <449880@nixpkgs.nixlore.dev>
References: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3393863987
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening since it's not clear if the workaround merged last night will be sufficient:

> The current tmpfs on x86 _64-linux is still 160 GB. I still need to reinstall the builders to make that larger. We might get lucky until then.
> 
> _Originally posted by @mweinelt in https://github.com/NixOS/nixpkgs/issues/449985#issuecomment-3392147751_
