From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Sun, 10 May 2026 10:22:06 +0000
Message-ID: <501286.c4415046534@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4415046534
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, feel free to ask https://matrix.to/#/#infra:nixos.org for such things (and not just for GNOME).  I'd also recommend to send independently mergeable large rebuilds early to `staging` (glib, gtk etc.).  Then the rebuild amount for the in-progress gnome branch will get smaller.
