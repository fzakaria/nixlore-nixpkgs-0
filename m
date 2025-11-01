From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Fails on eml files/processing emails
Date: Sat, 01 Nov 2025 13:52:09 +0000
Message-ID: <457509.c3476391194@nixpkgs.nixlore.dev>
In-Reply-To: <457509@nixpkgs.nixlore.dev>
References: <457509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457509#issuecomment-3476391194
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it by overlaying libreoffice from stable instead (`24.8.7.2`), and that works just fine. So something changed in libreoffice.

EDIT: It seems like others are experiencing this as well.
- https://github.com/gotenberg/gotenberg/issues/1170
- https://github.com/gotenberg/gotenberg/issues/1175
