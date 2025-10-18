From: "krankenwaerter" <krankenwaerter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sddm: Unable to use other themes than breeze
Date: Sat, 18 Oct 2025 09:11:40 +0000
Message-ID: <434963.c3418078471@nixpkgs.nixlore.dev>
In-Reply-To: <434963@nixpkgs.nixlore.dev>
References: <434963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434963#issuecomment-3418078471
X-GitHub-Login: krankenwaerter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try [#418223](https://github.com/NixOS/nixpkgs/pull/418223)

Seems unrelated. I have `theme = "${pkgs.sddm-sugar-dark}/share/sddm/themes/sugar-dark";` in my config, but since last week I get greeted with the fallback theme.
