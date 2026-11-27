From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wal-g: version update and major refactoring to allow handling of other databases
Date: Fri, 27 Nov 2026 13:04:12 +0000
Message-ID: <497414.c7219018536@nixpkgs.nixlore.dev>
In-Reply-To: <497414@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414#issuecomment-7219018536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request still has a lot of code duplication which can be reduced by using conditions in the right places.
