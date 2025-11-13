From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pingvin-share: drop
Date: Thu, 13 Nov 2025 20:11:33 +0000
Message-ID: <459713.c3529540189@nixpkgs.nixlore.dev>
In-Reply-To: <459713@nixpkgs.nixlore.dev>
References: <459713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459713#issuecomment-3529540189
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed I didn't know about this fork: it does not seem very known by the community nowadays, so I don't know what to do exactly

Not sure. As you said, it doesn't seem very popular (yet).

If we want to migrate, someone will have to step up and fix the build failure, though. When trying to build with `src` pointed to the fork, I'm still seeing the same error as on Hydra.
