From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 14:37:52 +0000
Message-ID: <482280.c3778473793@nixpkgs.nixlore.dev>
In-Reply-To: <482280@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280#issuecomment-3778473793
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this last year in relation to #390528, but then forgot about it again: https://github.com/illdefined/nixpkgs/commit/42a16be3065ca5aa53e0005cf192c33001ec8ceb

Most of the code is equivalent, but my variant explicitly sets the type of library to be built.
