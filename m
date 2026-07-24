From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Fri, 24 Jul 2026 13:57:11 +0000
Message-ID: <544735.c5070645486@nixpkgs.nixlore.dev>
In-Reply-To: <544735@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#issuecomment-5070645486
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/545118#issuecomment-5066276569

In short, it's a transient bug. It will get fixed soon once the pr containing the fix reaches the unstable channels and we update ci/pinned.json

For now the best we can do is retry the job
