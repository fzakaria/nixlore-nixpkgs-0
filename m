From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: 6.13.2 -> 7.0.1
Date: Mon, 02 Nov 2026 21:23:09 +0000
Message-ID: <579758.c6588799039@nixpkgs.nixlore.dev>
In-Reply-To: <579758@nixpkgs.nixlore.dev>
References: <579758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579758#issuecomment-6588799039
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dorion 7.0.1 is out and with that CEF sharing has an ENV to go along with it.

Dorion 7.0.1 pins `cef-dll-sys 146.6.0`, which does not yet include support for `NIX_CEF_BINARY`.
