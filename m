From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbdVlock: split out of kbd
Date: Mon, 29 Sep 2025 16:08:54 +0000
Message-ID: <447207.c3347856442@nixpkgs.nixlore.dev>
In-Reply-To: <447207@nixpkgs.nixlore.dev>
References: <447207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447207#issuecomment-3347856442
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This way, any user relying on kbd.vlock would (implicitly) receive the new kbdVlock and this change would be less breaking.

Not sure this is super needed as I don't think many people use this but I added it regardless.
