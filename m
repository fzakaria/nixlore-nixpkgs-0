From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyutils: use debian source as github source has disappeared
Date: Wed, 21 Jan 2026 21:26:11 +0000
Message-ID: <470874.c3781240420@nixpkgs.nixlore.dev>
In-Reply-To: <470874@nixpkgs.nixlore.dev>
References: <470874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470874#issuecomment-3781240420
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dthelegend I dont see a reason to keep this package:
- source was archived in 2022, then deleted
- has no maintainer (upstream and on nixpkgs)
- no packages seems to depend on it
