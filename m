From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Tue, 26 May 2026 16:28:12 +0000
Message-ID: <516273.c4546200938@nixpkgs.nixlore.dev>
In-Reply-To: <516273@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#issuecomment-4546200938
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still need to refine the fake drvs for the docfiles so that `nixpkgs-update` can at least manually update them, it definitely isn't really meant to be used this way :)
