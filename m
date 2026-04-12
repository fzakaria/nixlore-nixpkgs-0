From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.22.7 -> 4.23.5
Date: Sun, 12 Apr 2026 21:21:04 +0000
Message-ID: <508984.c4232770610@nixpkgs.nixlore.dev>
In-Reply-To: <508984@nixpkgs.nixlore.dev>
References: <508984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508984#issuecomment-4232770610
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixosTests.samba is failing on master (and also this PR). Tracked in https://github.com/NixOS/nixpkgs/issues/509254. I will rebase on the fix https://github.com/NixOS/nixpkgs/pull/509378 when it's merged.

Update: done.
