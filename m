From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhk-agent: fix startup EACCES on smart-macro docs copy
Date: Sun, 02 Aug 2026 22:14:01 +0000
Message-ID: <548597.c5160591236@nixpkgs.nixlore.dev>
In-Reply-To: <548597@nixpkgs.nixlore.dev>
References: <548597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548597#issuecomment-5160591236
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao (maintainer) — packaging-side workaround for the SmartMacroCopy EACCES startup failure until a uhk-agent release with UltimateHackingKeyboard/agent#3024 is available.

```
@ofborg build uhk-agent
```
