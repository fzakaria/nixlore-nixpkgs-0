From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: 1.29.4 -> 1.29.5, 1.28.0 -> 1.28.2
Date: Mon, 09 Feb 2026 12:44:55 +0000
Message-ID: <487198.c3871499921@nixpkgs.nixlore.dev>
In-Reply-To: <487198@nixpkgs.nixlore.dev>
References: <487198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487198#issuecomment-3871499921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The teengine test fails with some sniproxy test. I am not sure what this has to do with nginx, all nginx tests under nixosTests.nginx pass and I have this deployed since yesterday with no issue. Going to merge this because of the security issues that this PR fixes.
