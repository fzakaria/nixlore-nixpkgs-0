From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix overrideAttrs not behaving as expected
Date: Fri, 20 Feb 2026 02:26:09 +0000
Message-ID: <459488.c3931234985@nixpkgs.nixlore.dev>
In-Reply-To: <459488@nixpkgs.nixlore.dev>
References: <459488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459488#issuecomment-3931234985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what is going on here, finalAttrs is just being a bit to advanced for me....

Edit: apperantly I cannot reproduce this anymore in current nixos-unstable, so some other change to the override merchanis of presumable the fetchers fixed this. Thank god. 🙏🏼
