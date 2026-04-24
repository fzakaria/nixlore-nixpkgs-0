From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Fri, 24 Apr 2026 09:53:43 +0000
Message-ID: <513033.c4312277049@nixpkgs.nixlore.dev>
In-Reply-To: <513033@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#issuecomment-4312277049
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters Might not be the right place to ask this, but what do you think about adding a test to make sure future breakage can't happen? Just creating a simple disk and making sure that one can run something from an installed debian package for example.

IMO this would fit in here.
