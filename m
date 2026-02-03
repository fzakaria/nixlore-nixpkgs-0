From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] blocky: build time config checking, finalAttrs, add kuflierl as maintainer
Date: Tue, 03 Feb 2026 16:33:52 +0000
Message-ID: <486393.c3842362646@nixpkgs.nixlore.dev>
In-Reply-To: <486393@nixpkgs.nixlore.dev>
References: <486393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486393#issuecomment-3842362646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could argue that the config check is a breaking change but I would say that it prevents runtime errors which would have happened at a later point and it improved the overhaul user experience.
