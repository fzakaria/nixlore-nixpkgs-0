From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: nondeterminstic 2/5 of the time
Date: Sat, 11 Jul 2026 21:08:26 +0000
Message-ID: <537940.c4948764762@nixpkgs.nixlore.dev>
In-Reply-To: <537940@nixpkgs.nixlore.dev>
References: <537940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537940#issuecomment-4948764762
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the systemd patch is definitely acceptable. Patching mtools seems much more risky and I would avoid it. However, I have no stakes in mtools maintenance.
