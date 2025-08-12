From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Tue, 12 Aug 2025 18:35:54 +0000
Message-ID: <431307.c3180536109@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3180536109
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's basically the change I mentioned in https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3179518261. The only difference is that I've also added the qtwayland dependency. But interesting that it works for you without that on gnome/wayland.


And thanks for the mention of https://bugs.kde.org/show_bug.cgi?id=508069. I will keep an eye on that!
