From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: include .inc.properties files
Date: Sun, 22 Mar 2026 21:25:22 +0000
Message-ID: <502262.c4107016351@nixpkgs.nixlore.dev>
In-Reply-To: <502262@nixpkgs.nixlore.dev>
References: <502262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502262#issuecomment-4107016351
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my testing permission still worked...mostly. Permission prompts show up and are blocking access correctly. The permissions can still be set on a per-site base in the settings. Only the permissions panel didn't show any results. Some things in the security tab also only show `UnknownUnknown`  because of this but this only seems cosmetic. This is still a major oversight from my side so thanks for bringing this up.

I'm still going to mark this as security critical.
