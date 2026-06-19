From: "Martins3" <Martins3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Fri, 19 Jun 2026 13:11:07 +0000
Message-ID: <531858.c4751863286@nixpkgs.nixlore.dev>
In-Reply-To: <531858@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#issuecomment-4751863286
X-GitHub-Login: Martins3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the review comments, I've pushed three commits. If that looks good, I can squash them.

selftest:
```txt
🧀  tree
.
├── bin
│   └── crash
├── include
│   └── crash
│       └── defs.h
└── share
    └── man
        └── man8
            └── crash.8.gz
```
