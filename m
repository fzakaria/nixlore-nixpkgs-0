From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sun, 02 Nov 2025 10:46:02 +0000
Message-ID: <451324.c3477858560@nixpkgs.nixlore.dev>
In-Reply-To: <451324@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#issuecomment-3477858560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On reflection, I agree we should check that `head_ref` matches `backport-*`. One less thing to have in the back of our minds when reviewing future changes.

The latest push does that. Only the last commit belongs to this PR.
