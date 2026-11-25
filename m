From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu{-primehack}: add update regex to the variants
Date: Wed, 25 Nov 2026 15:18:37 +0000
Message-ID: <593017.c7166638134@nixpkgs.nixlore.dev>
In-Reply-To: <593017@nixpkgs.nixlore.dev>
References: <593017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593017#issuecomment-7166638134
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the regex does account for the letter, the likely issue is that the sorting of the tags puts letter releases below the initial release.
