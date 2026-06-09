From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kani: init at 0.67.0
Date: Tue, 09 Jun 2026 22:30:15 +0000
Message-ID: <465718.c4664682477@nixpkgs.nixlore.dev>
In-Reply-To: <465718@nixpkgs.nixlore.dev>
References: <465718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465718#issuecomment-4664682477
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to make a nix recipe that would follow their upstream building guide, but it doesn't play nicely with nix sandbox due to wanting to do some `rustup` things and generally being very ad-hoc.
