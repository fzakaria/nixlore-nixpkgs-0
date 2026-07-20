From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] google-fonts: split into individual font packages
Date: Mon, 20 Jul 2026 22:25:28 +0000
Message-ID: <511127.c5027868242@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127#issuecomment-5027868242
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magicquark Thanks! I gave this some more thought today and I think I found a solution to keep the package in `pkgs/by-name` while still making nixpkgs-vet happy and keeping the update script working. :)
