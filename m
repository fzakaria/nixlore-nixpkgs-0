From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {findutils,gnumake,gzip,less}: adopt, cleanup
Date: Tue, 30 Dec 2025 13:46:02 +0000
Message-ID: <474210.c3699398120@nixpkgs.nixlore.dev>
In-Reply-To: <474210@nixpkgs.nixlore.dev>
References: <474210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474210#issuecomment-3699398120
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting, apologies. I had thought that the eval workflow would catch issues with the updateScript and the bootstrap process, but clearly not. Will definitely test these manually in the future.
