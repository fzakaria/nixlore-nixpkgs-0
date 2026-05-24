From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Sun, 24 May 2026 18:30:29 +0000
Message-ID: <523163.c4529616929@nixpkgs.nixlore.dev>
In-Reply-To: <523163@nixpkgs.nixlore.dev>
References: <523163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523163#issuecomment-4529616929
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, thanks for the ping! I'm working on updating Sage to 10.9, which is compatible with mpmath 1.4. If I don't manage to get it done by tomorrow, we could add an override to use an older version of mpmath for Sage as a stopgap for 26.05.
