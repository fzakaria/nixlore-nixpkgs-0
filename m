From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: init at 0.1.0
Date: Tue, 21 Jul 2026 21:04:13 +0000
Message-ID: <492119.c5039031831@nixpkgs.nixlore.dev>
In-Reply-To: <492119@nixpkgs.nixlore.dev>
References: <492119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492119#issuecomment-5039031831
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, upstream has recommendations on update frequency and recommended config file location (see [PACKAGING.md](https://github.com/rustls/upki/blob/main/PACKAGING.md)), so I don't see why we couldn't ship a systemd timer + unit.
