From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add X-Real-Port to recommended proxy config
Date: Fri, 21 Aug 2026 16:53:50 +0000
Message-ID: <512309.c5372780982@nixpkgs.nixlore.dev>
In-Reply-To: <512309@nixpkgs.nixlore.dev>
References: <512309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512309#issuecomment-5372780982
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if it's more of a niche thing, why do we add it in here? I don't think it's wise adding more headers random applications expect, at some point that should be done by the people deploying that.
