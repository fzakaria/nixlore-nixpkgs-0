From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-26.05]_zeal:_0.8.1_=E2=86=92_?= =?utf-8?q?0.9.1?=
Date: Sat, 24 Oct 2026 17:34:16 +0000
Message-ID: <577142.c6387371427@nixpkgs.nixlore.dev>
In-Reply-To: <577142@nixpkgs.nixlore.dev>
References: <577142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577142#issuecomment-6387371427
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any new version might bring new bugs, it's not like they are advertised in the changelog.

policy says:
```
✔️ Package version updates

    ✔️ Patch versions with fixes
    ✔️ Minor versions with new functionality, but no breaking changes
```
In < 1.0.0 minor usually acts as major so I would say this doesn't qualify but I dont use stable/backports.
