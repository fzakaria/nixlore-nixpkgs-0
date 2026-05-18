From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.customisation: small performance improvements for `extendDerivation`
Date: Mon, 18 May 2026 12:52:00 +0000
Message-ID: <520652.c4477852672@nixpkgs.nixlore.dev>
In-Reply-To: <520652@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652#issuecomment-4477852672
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We couldn't pull out the attribute set construction into a function over the output name?
