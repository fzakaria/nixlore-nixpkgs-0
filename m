From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-server: 0.19.18 -> 0.19.19
Date: Sat, 13 Jun 2026 18:17:31 +0000
Message-ID: <531402.c4699378576@nixpkgs.nixlore.dev>
In-Reply-To: <531402@nixpkgs.nixlore.dev>
References: <531402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531402#issuecomment-4699378576
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error log does not change.

Btw, there is an experimental feature in nixpkgs-review-gha to try to identify packages that fail both in the PR and on the base branch (see https://github.com/Defelo/nixpkgs-review-gha#identify-still-failing-packages). It doesn't (yet?) compare the build logs, but I'd appreciate if more people could test this and provide some feedback :slightly_smiling_face:
