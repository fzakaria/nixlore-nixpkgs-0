From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.1
Date: Wed, 22 Jul 2026 19:58:10 +0000
Message-ID: <542689.c5050831111@nixpkgs.nixlore.dev>
In-Reply-To: <542689@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689#issuecomment-5050831111
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AH! I see now sorry for the confusion!

I don't think that is easier to comprehend as they aren't "bundled w/nimble" and nothing in the `nimble` help describes it that way (to the extent that nimble is documented in the first place).

I think `useSystemNim = false` more clearly describes what is changing when modified. 

Case in point I thought you were describing the opposite scenario based on the name.
