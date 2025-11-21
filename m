From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Fri, 21 Nov 2025 06:41:18 +0000
Message-ID: <463615.c3561634217@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3561634217
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe there is some font config regression from the upstream (chromium) side. e.g. https://issues.chromium.org/issues/460169418

> Also, aside from Inter, I have no other font packages that aren't baseline on my NixOS.

Have you tried installing some CJK fonts to your system? https://nixos.wiki/wiki/Fonts
