From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: remove with lib from meta; hardcoded pname; misc
Date: Thu, 12 Mar 2026 14:08:48 +0000
Message-ID: <499258.rc2924922196@nixpkgs.nixlore.dev>
In-Reply-To: <499258.patch.26003376a81a@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev> <499258.patch.26003376a81a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258#discussion_r2924922196
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/6.nix b/pkgs/development/python-modules/django/6.nix

this is django_6 and modernize is a weird term from removing `with lib` from `meta`
