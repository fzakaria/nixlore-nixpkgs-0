From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] detect-secrets: fix src hash mismatch
Date: Thu, 03 Dec 2026 16:27:22 +0000
Message-ID: <597097.c7384868726@nixpkgs.nixlore.dev>
In-Reply-To: <597097@nixpkgs.nixlore.dev>
References: <597097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597097#issuecomment-7384868726
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is actual history necessary to run the tests correctly? presumably not since it passes (or they don't check for history even when the test would need it to be correct.)
