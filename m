From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Sun, 07 Dec 2025 07:41:42 +0000
Message-ID: <467747.rc2596139631@nixpkgs.nixlore.dev>
In-Reply-To: <467747.rc2595312624@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev> <467747.rc2595312624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#discussion_r2596139631
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/country-list/default.nix b/pkgs/development/python-modules/country-list/default.nix

Oh, sorry, I totally missed the tests file. I made it work with `pytestCheckHook` now. :+1:
