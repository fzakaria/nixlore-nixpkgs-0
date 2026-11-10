From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: 1.2.6 -> 1.2.7
Date: Tue, 10 Nov 2026 11:52:17 +0000
Message-ID: <585042.r5841315901@nixpkgs.nixlore.dev>
In-Reply-To: <585042@nixpkgs.nixlore.dev>
References: <585042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585042#pullrequestreview-5841315901
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This fails to build to me as is because it's not finding sqlite. The proposed changes fix it for me and tgrep seems to work.
