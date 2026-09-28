From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphql-subscription-manager: fix license
Date: Mon, 28 Sep 2026 18:25:52 +0000
Message-ID: <567972.c5876029852@nixpkgs.nixlore.dev>
In-Reply-To: <567972@nixpkgs.nixlore.dev>
References: <567972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567972#issuecomment-5876029852
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't specified anywhere whether it's GPLv3+ or GPLv3. I opened an issue https://github.com/Danielhiversen/PyGraphqlWebsocketManager/issues/38 , but since the repository looks a bit stale, I think it's safe enough to set it to GPLv3 to avoid leaving the PR hanging; if upstream decides it's the "+" version, I'll update it accordingly.
