From: "InSelfControll" <InSelfControll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal-update.yaml Warp-Terminal auto update and rebuild.
Date: Thu, 04 Sep 2025 12:38:21 +0000
Message-ID: <440135.c3253503971@nixpkgs.nixlore.dev>
In-Reply-To: <440135@nixpkgs.nixlore.dev>
References: <440135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440135#issuecomment-3253503971
X-GitHub-Login: InSelfControll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if all apps built the same we can do it like this for all at once.
Just to understand where should I add this?
passthru.updateScript
in the app package.nix?
