From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rose-pine-gtk-theme: reinit at 2.2.0
Date: Wed, 30 Sep 2026 17:42:10 +0000
Message-ID: <568466.c5916535548@nixpkgs.nixlore.dev>
In-Reply-To: <568466@nixpkgs.nixlore.dev>
References: <568466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568466#issuecomment-5916535548
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `dontConfigure` alongside the existing `dontBuild`; the configure phase only printed "no configure script, doing nothing".
