From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apl387: init at 0-unstable-2025-12-13
Date: Tue, 30 Dec 2025 19:22:54 +0000
Message-ID: <475296.r3619087811@nixpkgs.nixlore.dev>
In-Reply-To: <475296@nixpkgs.nixlore.dev>
References: <475296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475296#pullrequestreview-3619087811
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hmm this seems to only produce `APL385.tff`
```
result
└── share
    └── fonts
        └── truetype
            └── APL385.ttf
```
which is also provided from APL386 (both have the same file hash)
