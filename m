From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: 1.99.1 -> 1.100.0
Date: Sat, 21 Nov 2026 17:02:24 +0000
Message-ID: <586088.c7066162299@nixpkgs.nixlore.dev>
In-Reply-To: <586088@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088#issuecomment-7066162299
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, yay!

For easier backporting, mind splitting `rust: 1.99.1 -> 1.100.0` into `rust_1_100: init at 1.100.0`, `rust: 1.99.1 -> 1.100.0`, and `rust_1_99: drop`?
