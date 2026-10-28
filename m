From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge-mtg: add wayland window icon
Date: Wed, 28 Oct 2026 17:40:18 +0000
Message-ID: <481633.c6476224253@nixpkgs.nixlore.dev>
In-Reply-To: <481633@nixpkgs.nixlore.dev>
References: <481633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481633#issuecomment-6476224253
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I don't think this makes sense in upstream.

Upstream does not add desktop files on their linux installation. This patch is pointing the wayland window icon to the icon I explicitly added on this derivation
