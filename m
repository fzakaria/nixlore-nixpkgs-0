From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.31.6 -> 1.31.9
Date: Tue, 24 Feb 2026 15:02:04 +0000
Message-ID: <493677.c3952674140@nixpkgs.nixlore.dev>
In-Reply-To: <493677@nixpkgs.nixlore.dev>
References: <493677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493677#issuecomment-3952674140
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm guessing in meantime we could add `meta.broken = stdenvNoCC.hostPlatform.isDarwin`?~~

Waiting on https://github.com/NixOS/nixpkgs/pull/493943 to be merged
