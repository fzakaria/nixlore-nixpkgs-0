From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: abort lazily in internallyDisallowedAttrPathsOverlay
Date: Sun, 05 Jul 2026 15:07:17 +0000
Message-ID: <537799.c4886499653@nixpkgs.nixlore.dev>
In-Reply-To: <537799@nixpkgs.nixlore.dev>
References: <537799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537799#issuecomment-4886499653
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the [discussion](https://github.com/NixOS/nixpkgs/pull/538143) around `lib.warnOnInstantiate`, I've pushed an outputs-based approach and updated the PR description.

@infinisil and @llakala, it'd be great if you're able to take another look.
