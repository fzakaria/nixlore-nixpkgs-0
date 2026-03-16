From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Many) Haskell packages relying on c2hs for bindings break with gcc15/C23 default
Date: Mon, 16 Mar 2026 10:24:17 +0000
Message-ID: <478368.c4066632940@nixpkgs.nixlore.dev>
In-Reply-To: <478368@nixpkgs.nixlore.dev>
References: <478368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478368#issuecomment-4066632940
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved on staging. Due to the limited support of c2hs for C23, variants of this issue may still crop up in the future, though.
