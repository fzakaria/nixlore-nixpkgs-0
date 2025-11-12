From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wild: make wrapped default, add wild-unwrapped
Date: Wed, 12 Nov 2025 17:01:44 +0000
Message-ID: <460568.c3522968613@nixpkgs.nixlore.dev>
In-Reply-To: <460568@nixpkgs.nixlore.dev>
References: <460568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460568#issuecomment-3522968613
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine for this breaking change post branch-off. I'd prefer linkers to be wrapped and have a separate `-unwrapped` derivation.
