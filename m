From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clickhouse: tests: Add basic Selenium test
Date: Sun, 26 Oct 2025 09:17:01 +0000
Message-ID: <455553.c3448249673@nixpkgs.nixlore.dev>
In-Reply-To: <455553@nixpkgs.nixlore.dev>
References: <455553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455553#issuecomment-3448249673
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu I was surprised but how little Selenium tests we have in NixOS, just testing the basic user journey of first steps from initial setup. 

Maybe this is more useful as an example of what can be done. The LTS test for this particular one fails as a different version number is shown to the user.
