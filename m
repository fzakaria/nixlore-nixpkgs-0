From: "elisaado" <elisaado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 15 Dec 2025 14:26:50 +0000
Message-ID: <459790.c3655930110@nixpkgs.nixlore.dev>
In-Reply-To: <459790@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#issuecomment-3655930110
X-GitHub-Login: elisaado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this using mobile-nixOS on a Oneplus 6... works! (except for the onscreen keyboard)

Switching the "on-screen keyboard" option in settings to off, and then back to "maliit" causes the keyboard to work briefly, though notifications report that `maliit-keyboard-wrapped-wrapped` is crashing.
