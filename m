From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-material-gtk-theme: reinit at 0-unstable-2024-08-09
Date: Wed, 30 Sep 2026 17:42:03 +0000
Message-ID: <568425.c5916533813@nixpkgs.nixlore.dev>
In-Reply-To: <568425@nixpkgs.nixlore.dev>
References: <568425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568425#issuecomment-5916533813
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `dontConfigure` alongside the existing `dontBuild`; the configure phase only printed "no configure script, doing nothing".
