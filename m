From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] home-assistant: 2026.8.3 -> 2026.9.0
Date: Thu, 03 Sep 2026 03:48:07 +0000
Message-ID: <559280.rc3920844174@nixpkgs.nixlore.dev>
In-Reply-To: <559280.rc3919473080@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev> <559280.rc3919473080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280#discussion_r3920844174
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix

The library depends on the intents, so it's one or the other.
