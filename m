From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 11:00:38 +0000
Message-ID: <458083.c3490552478@nixpkgs.nixlore.dev>
In-Reply-To: <458083@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#issuecomment-3490552478
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> edited: I rebased this pr.

That's very nice of you to show the diff like that every time. 2 comments on that:

1. You can use `diff` near the code block back-ticks, as explained [here](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-and-highlighting-code-blocks#syntax-highlighting), to make the diff clearer (see my edit for your previous comments).
2. You can create [`fixup` commits](https://git-scm.com/docs/git-commit/2.51.0#Documentation/git-commit.txt---fixupamendrewordcommit) and then once we settle upon a diff we can easily squash the fixup commits.
