From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wewa: init at 0.3.5
Date: Thu, 23 Jul 2026 21:26:00 +0000
Message-ID: <531701.c5063657713@nixpkgs.nixlore.dev>
In-Reply-To: <531701@nixpkgs.nixlore.dev>
References: <531701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531701#issuecomment-5063657713
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason, when I'm building this, running `wewa --version` gives me `wewa 0.2.0`. Does this happen for you as well?

yeah, upstream forgot to change it lol

https://github.com/ownself/wewa/blob/906c70e2f702cb9850038fb5dd5f5d88614590be/Cargo.toml#L3
