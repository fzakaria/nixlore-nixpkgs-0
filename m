From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice-collabora
Date: Mon, 20 Oct 2025 06:43:24 +0000
Message-ID: <453652.c3420770975@nixpkgs.nixlore.dev>
In-Reply-To: <453652@nixpkgs.nixlore.dev>
References: <453652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453652#issuecomment-3420770975
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it seems to be at least fine on unstable. Looks like some test-disabling needs backporting, but I don't understand how the version and test-blocklist got desynced on 25.05
