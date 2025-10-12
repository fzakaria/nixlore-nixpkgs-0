From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs
Date: Sun, 12 Oct 2025 09:05:40 +0000
Message-ID: <451196.c3394086961@nixpkgs.nixlore.dev>
In-Reply-To: <451196@nixpkgs.nixlore.dev>
References: <451196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451196#issuecomment-3394086961
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should mention that I already tried changing the sandbox option from `true` to `relaxed`, but the nodejs build still fails (after a looong build time). Alas, I did not ccapture that particular error message.

I'm talking about that error here, which is the only one I could investigate. The error regarding sandbox only supported as relaxed, unfortunately I can't help you with that, I don't know enough about Nix sandbox.
