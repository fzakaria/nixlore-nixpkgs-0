From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inflate64: 1.0.1 -> 1.0.0
Date: Wed, 27 Aug 2025 08:11:12 +0000
Message-ID: <436811.c3227229532@nixpkgs.nixlore.dev>
In-Reply-To: <436811@nixpkgs.nixlore.dev>
References: <436811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436811#issuecomment-3227229532
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggested downgrade by the bot seems to have the same issue as PR #436261 for pybcj (by the same author): the "tagged" release in the repository is behind the actual (packaged) version. Is this a common/known problem with the auto-updater and, if so, how is this usually handled?
