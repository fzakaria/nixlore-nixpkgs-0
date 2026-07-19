From: "vytas7" <vytas7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.falcon: refactor
Date: Sun, 19 Jul 2026 20:23:25 +0000
Message-ID: <543185.rc3611293099@nixpkgs.nixlore.dev>
In-Reply-To: <543185.rc3611270058@nixpkgs.nixlore.dev>
References: <543185@nixpkgs.nixlore.dev> <543185.rc3611270058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543185#discussion_r3611293099
X-GitHub-Login: vytas7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix

Indeed, Falcon supports all recent Pytest versions including 9.1. (I actually fixed 9.1-compatibility just in the 4.3.1 patches.)

@hoh could you accept this change? :slightly_smiling_face:
