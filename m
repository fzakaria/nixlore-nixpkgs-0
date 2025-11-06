From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-sdk: disable tests that require network access
Date: Thu, 06 Nov 2025 01:09:23 +0000
Message-ID: <458917.c3494355715@nixpkgs.nixlore.dev>
In-Reply-To: <458917@nixpkgs.nixlore.dev>
References: <458917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458917#issuecomment-3494355715
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like another test case also wants network access - `test_issue_690_oauth_access`.

@booxter added to the list. This game of Whack-A-Mole isn't giving me much confidence in the upstream package.
