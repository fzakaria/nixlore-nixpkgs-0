From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] google-fonts: split into individual font packages
Date: Sun, 03 May 2026 22:19:05 +0000
Message-ID: <511127.c4367313355@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127#issuecomment-4367313355
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to make sure both usage patterns are adequately supported, so I've added `google-fonts-full` to mimic the behavior of current `google-fonts` when `fonts` is not overridden.
