From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.apps.onlyoffice: 10.2.0 -> 10.1.2
Date: Wed, 23 Sep 2026 12:17:52 +0000
Message-ID: <566003.r5290810171@nixpkgs.nixlore.dev>
In-Reply-To: <566003@nixpkgs.nixlore.dev>
References: <566003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566003#pullrequestreview-5290810171
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fixing the hash is good, but I'm kind of against rolling back the version, because the bug is upstream and not in nixpkgs. So please report the bug upstream and then you can bump the version when a new release is out.
