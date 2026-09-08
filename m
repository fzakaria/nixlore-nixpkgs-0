From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.cangjie: fix version, modernize, switch upstream
Date: Tue, 08 Sep 2026 06:08:33 +0000
Message-ID: <561108.rc3954853703@nixpkgs.nixlore.dev>
In-Reply-To: <561108.patch.76ce80ce9666@nixpkgs.nixlore.dev>
References: <561108@nixpkgs.nixlore.dev> <561108.patch.76ce80ce9666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561108#discussion_r3954853703
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix

We should also update the homepage 
```suggestion
    homepage = "https://gitlab.freedesktop.org/cangjie/ibus-cangjie";
```
