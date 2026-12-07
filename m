From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Mon, 07 Dec 2026 16:07:22 +0000
Message-ID: <504370.c7488088470@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-7488088470
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@1000101](https://github.com/1000101) do you use fingerprint login?

Yes I do. The problem went away after a month or so, I guess it's related to [this](https://github.com/NixOS/nixpkgs/commit/8132070bfcf302d9ca6d92629fa92666d9d0502d)? Anyway, I already switched to 26.11 and the problem seems to be fixed there.
