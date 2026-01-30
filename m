From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umple: init at 1.37.0
Date: Fri, 30 Jan 2026 06:28:24 +0000
Message-ID: <484566.c3822094551@nixpkgs.nixlore.dev>
In-Reply-To: <484566@nixpkgs.nixlore.dev>
References: <484566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484566#issuecomment-3822094551
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Umple should technically work on any platform with a JRE afaik, but since the opentxl build-time dependency is amd64-only, I've updated its platforms to reflect that. Let me know if I should put it back
