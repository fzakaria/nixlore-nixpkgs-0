From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Wed, 29 Oct 2025 23:00:18 +0000
Message-ID: <428369.c3464761060@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3464761060
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I don't know what the PR/prepare CI failure is telling me, so I would appreciate some help to fix that.

Looks like its simply some sort of github burp? Maybe force push again so the runs get retried?

(Do note there's a commit by somebody else that references this PR to address a MacOS concern that you might want to pull in.)
