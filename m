From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pango: pango crashes on macOS when an emoji is entered into a text field
Date: Fri, 06 Mar 2026 16:26:30 +0000
Message-ID: <495186.c4012715933@nixpkgs.nixlore.dev>
In-Reply-To: <495186@nixpkgs.nixlore.dev>
References: <495186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495186#issuecomment-4012715933
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submitting a PR fixing a bug is always good (but not always easy to get merged); I did not suggest it as I haven't done much GTK-ecosystem mainteance lately, so it would be other maintainers saying what this needs for merging, e.g. in terms of the comment .possibly giving a brief summary of the issue).

Looks reasonable to me, from a glance.

If the commit is already inside a normally-not-rebased branch, fetching the upstream commit is probably preferred.
