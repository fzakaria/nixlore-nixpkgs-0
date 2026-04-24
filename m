From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xr-chaperone: init at 0-unstable-2026-05-20
Date: Fri, 24 Apr 2026 16:02:35 +0000
Message-ID: <513111.c4314542401@nixpkgs.nixlore.dev>
In-Reply-To: <513111@nixpkgs.nixlore.dev>
References: <513111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513111#issuecomment-4314542401
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the PR Lint CI is unhappy, telling me to set `__structuredAttrs = true;`, i have never heard of this, and searching for it gives me a bunch of examples where its enabled for something else to work. So i dont know why its needed, but i will add it. If someone has a TLDR for why thats needed, i would love to learn.
