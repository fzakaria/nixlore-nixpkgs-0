From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: morgen: GPU access not allowed
Date: Tue, 11 Aug 2026 16:07:05 +0000
Message-ID: <507495.c5255680490@nixpkgs.nixlore.dev>
In-Reply-To: <507495@nixpkgs.nixlore.dev>
References: <507495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507495#issuecomment-5255680490
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

merged the update and created a backport to 26.05. Haven't used morgen in a while, but it should be fixed now - at least everything is working as expected on my machine when using the patch locally.
