From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.33.0 -> 3.35.0
Date: Fri, 27 Nov 2026 17:54:58 +0000
Message-ID: <593471.c7224922388@nixpkgs.nixlore.dev>
In-Reply-To: <593471@nixpkgs.nixlore.dev>
References: <593471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593471#issuecomment-7224922388
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build issue on darwin is due to the sandbox. Hydra builds darwin with the sandbox disabled so this is fine.
