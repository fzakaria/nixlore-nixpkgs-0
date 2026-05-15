From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.11] warpgate: 0.18.0 -> 0.23.4
Date: Fri, 15 May 2026 12:38:48 +0000
Message-ID: <520399.c4459820425@nixpkgs.nixlore.dev>
In-Reply-To: <520399@nixpkgs.nixlore.dev>
References: <520399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520399#issuecomment-4459820425
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build, can you backport the individual commits from master?
This way we also have a clean cherry pick history.
```
a69e459d2b4e (update-warpgate) warpgate: 0.23.1 -> 0.23.4
4296b8f8db26 warpgate: 0.21.1 -> 0.23.1
bcb4fb4c35e2 warpgate: 0.19.1 -> 0.21.1
fd31a55c2e6f warpgate: 0.19.0 -> 0.19.1
51d26cc134a7 warpgate: 0.18.0 -> 0.19.0
```
