From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unicodedata2: modernize and migrate to pyproject
Date: Fri, 22 May 2026 06:52:09 +0000
Message-ID: <522865.r4343191459@nixpkgs.nixlore.dev>
In-Reply-To: <522865@nixpkgs.nixlore.dev>
References: <522865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522865#pullrequestreview-4343191459
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, though please target staging with it since it causes pretty expensive rebuilds for a refactor that's not urgent.
