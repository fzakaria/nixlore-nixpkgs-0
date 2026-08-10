From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linphonePackages.linphone-desktop: 6.1.0 -> 6.2.0
Date: Mon, 10 Aug 2026 16:53:25 +0000
Message-ID: <549923.c5243317227@nixpkgs.nixlore.dev>
In-Reply-To: <549923@nixpkgs.nixlore.dev>
References: <549923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549923#issuecomment-5243317227
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox Can you give this new build a shot? I added a symlink to nixpkgs' cert bundle and fixed the path resolution, hopefully linphone can work with it.
