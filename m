From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.systemd-python: Unable to read from journald since `buildInputs` change
Date: Wed, 29 Jul 2026 06:01:37 +0000
Message-ID: <546650.c5113824176@nixpkgs.nixlore.dev>
In-Reply-To: <546650@nixpkgs.nixlore.dev>
References: <546650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546650#issuecomment-5113824176
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened up a revert, I forgot to run tests with journaling beforehand
