From: "CristianCapsuna" <CristianCapsuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: switch to binary distribution from GCS
Date: Sat, 11 Apr 2026 17:09:37 +0000
Message-ID: <506671.c4229829107@nixpkgs.nixlore.dev>
In-Reply-To: <506671@nixpkgs.nixlore.dev>
References: <506671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506671#issuecomment-4229829107
X-GitHub-Login: CristianCapsuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood. Thank you for the feedback Markus, Ben and Omar. It's been very educational for me and I appreciate your time. I suspect Ben is right and the NPM package temporarily disappeared, as I started this work because claude-code was broken due to missing upstream. Anyway, I am happy to close this PR and use claude-code-bin. It would be nice if claude-code eventually used the binary distribution as that is the official install method now. I may come back with another attempt doing that later but I will be a a bit busy in the near future.
