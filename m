From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: fix build
Date: Sat, 03 Jan 2026 22:02:07 +0000
Message-ID: <476659.c3707398119@nixpkgs.nixlore.dev>
In-Reply-To: <476659@nixpkgs.nixlore.dev>
References: <476659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476659#issuecomment-3707398119
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took me a bit to figure out the correct attribute to build (`dwarf-fortress-packages.dwarf-fortress_0_4*`), since the unfuck part does nothing in versions 50+
