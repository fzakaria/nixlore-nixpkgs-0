From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] home-assistant: 2026.8.3 -> 2026.9.0
Date: Thu, 03 Sep 2026 13:18:32 +0000
Message-ID: <559280.rc3924952288@nixpkgs.nixlore.dev>
In-Reply-To: <559280.rc3919473080@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev> <559280.rc3919473080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280#discussion_r3924952288
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix

Fine, I guess then it can stay. It really doesn't make sense to move intents into the generic package set.
