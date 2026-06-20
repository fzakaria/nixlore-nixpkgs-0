From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umple: init at 1.37.0
Date: Sat, 20 Jun 2026 01:54:34 +0000
Message-ID: <484566.c4755973308@nixpkgs.nixlore.dev>
In-Reply-To: <484566@nixpkgs.nixlore.dev>
References: <484566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484566#issuecomment-4755973308
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should note that setting `__structuredAttrs = true` breaks the Gradle part of the update script (I guess the Gradle update script in nixpkgs doesn't work with structured attrs yet?), but I'll do it to make nixpkgs-vet happy.

Opened #532975 to address this
