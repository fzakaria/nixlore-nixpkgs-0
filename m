From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.apps.onlyoffice: 10.2.0 -> 10.1.2
Date: Wed, 23 Sep 2026 12:24:32 +0000
Message-ID: <566003.c5794749543@nixpkgs.nixlore.dev>
In-Reply-To: <566003@nixpkgs.nixlore.dev>
References: <566003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566003#issuecomment-5794749543
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm kind of against rolling back the version because the bug is upstream and not in nixpkgs.

That does not really make sense to me: it's unclear at this point whether the bug is upstream or in the nixpkgs packaging. Regardless of whether the bug is upstream, though, I think a version not working would be a reasonable motivation for not accepting that version into nixpkgs yet.
