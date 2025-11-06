From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-sdk: disable tests that require network access
Date: Thu, 06 Nov 2025 00:17:24 +0000
Message-ID: <458917.c3494205322@nixpkgs.nixlore.dev>
In-Reply-To: <458917@nixpkgs.nixlore.dev>
References: <458917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458917#issuecomment-3494205322
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like another test case also wants network access - `test_issue_690_oauth_access`.
