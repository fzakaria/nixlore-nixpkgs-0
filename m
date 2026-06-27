From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keras: 3.14.1 -> 3.15.0
Date: Sat, 27 Jun 2026 21:50:29 +0000
Message-ID: <535171.c4822124943@nixpkgs.nixlore.dev>
In-Reply-To: <535171@nixpkgs.nixlore.dev>
References: <535171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535171#issuecomment-4822124943
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

litert-torch is not in nixpkgs, and tests that use it guard. try/except (ImportError, ModuleNotFoundError)
