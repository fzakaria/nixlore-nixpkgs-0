From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ImageMagick has an Out-of-bounds Write via InterpretImageFilename
Date: Fri, 27 Mar 2026 15:47:49 +0000
Message-ID: <504035.c4143543181@nixpkgs.nixlore.dev>
In-Reply-To: <504035@nixpkgs.nixlore.dev>
References: <504035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504035#issuecomment-4143543181
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed by https://github.com/NixOS/nixpkgs/pull/502844
@LeSuisse This isn't the first time I've been pinged for a vulnerability that has already been fixed. Please fix your tracker asap!
Note that the fix is only on staging atm.
