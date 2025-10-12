From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-connect: 24.7.25.0 -> 25.9.6.0
Date: Sun, 12 Oct 2025 16:39:04 +0000
Message-ID: <449800.r3329101384@nixpkgs.nixlore.dev>
In-Reply-To: <449800@nixpkgs.nixlore.dev>
References: <449800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449800#pullrequestreview-3329101384
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I went ahead and changed it to `gitUpdater` in my PR. nix-update could switch to using the sourcehut API, but it is strange that other repos seem to have the tags in the feed.

Reviewed-by: JuneStepp <JuneStepp@users.noreply.github.com>
