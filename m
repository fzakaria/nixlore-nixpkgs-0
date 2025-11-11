From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08 (x86_64 only)
Date: Tue, 11 Nov 2025 11:24:52 +0000
Message-ID: <458794.c3516404138@nixpkgs.nixlore.dev>
In-Reply-To: <458794@nixpkgs.nixlore.dev>
References: <458794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458794#issuecomment-3516404138
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is perfectly fine; since it's a mode that wasn't previously supported.
You could call it a partial bug fix- so it's still better than before.

It's statistically unlikely another user will install NixOS for the first time and run into this. And if they do, they'd probably go to the issue above after googling it. So we're good.
