From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox, thunderbird: enable LTO on Darwin
Date: Wed, 21 Jan 2026 10:34:21 +0000
Message-ID: <457369.c3777364043@nixpkgs.nixlore.dev>
In-Reply-To: <457369@nixpkgs.nixlore.dev>
References: <457369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457369#issuecomment-3777364043
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, it seems bad on Hydra:
https://hydra.nixos.org/eval/1822165?filter=firefox

Maybe our builders just don't have enough RAM for this?  Noticed on https://matrix.to/#/#macos:nixos.org
