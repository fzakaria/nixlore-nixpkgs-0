From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cl: fails build: escript: Not an archive file
Date: Wed, 30 Jul 2025 12:16:53 +0000
Message-ID: <428625.c3136035305@nixpkgs.nixlore.dev>
In-Reply-To: <428625@nixpkgs.nixlore.dev>
References: <428625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428625#issuecomment-3136035305
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have fixed this: https://github.com/NixOS/nixpkgs/pull/423137

Could it be that you're on a snapshot before that PR was merged and made it to unstable?
