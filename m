From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aw-core: 0.5.17 -> 0.5.18
Date: Fri, 16 Oct 2026 00:12:56 +0000
Message-ID: <573451.c6204999392@nixpkgs.nixlore.dev>
In-Reply-To: <573451@nixpkgs.nixlore.dev>
References: <573451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573451#issuecomment-6204999392
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on master, `activitywatch` builds fine and the binaries seem to run. on staging-next, unfortunately, i can't test `activitywatch` as `pyqt6` is broken, so `aw-qt` does not build.

there's no rush in testing this, and if you'd like to wait or go with something else, that's fine. i don't actually use the activitywatch software; i just noticed it was broken in the current staging-next cycle and wanted to offer a fix before it reached master and caused breakage. i would take no offense or inconvenience at waiting or closing this. entirely up to you :)
