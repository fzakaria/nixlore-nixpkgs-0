From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] [25.05] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 28 Oct 2025 15:36:55 +0000
Message-ID: <456422.c3457127305@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422#issuecomment-3457127305
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to include some more backports to make the cherry-picks correct:
- https://github.com/NixOS/nixpkgs/pull/445406
- https://github.com/NixOS/nixpkgs/pull/418901
- https://github.com/NixOS/nixpkgs/pull/449676
- https://github.com/NixOS/nixpkgs/pull/444734
