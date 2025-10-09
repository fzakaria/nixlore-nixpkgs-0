From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.customisation: add `getFinalPassthruWith` for unified missing `finalAttrs.passthru.<attr>` handling
Date: Thu, 09 Oct 2025 10:15:47 +0000
Message-ID: <446760.c3385163094@nixpkgs.nixlore.dev>
In-Reply-To: <446760@nixpkgs.nixlore.dev>
References: <446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446760#issuecomment-3385163094
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not looked at this our thought about this in-depth, but my gut tells me this is overly specific to be put in `lib`.
