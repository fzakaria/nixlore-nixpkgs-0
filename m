From: "jpalharini" <jpalharini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimme-aws-creds: pin okta version
Date: Wed, 08 Jul 2026 20:17:32 +0000
Message-ID: <494062.c4918844294@nixpkgs.nixlore.dev>
In-Reply-To: <494062@nixpkgs.nixlore.dev>
References: <494062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494062#issuecomment-4918844294
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the long delay.
> 
> I think what @FliegendeWurst is saying makes sense, we could add an okta_2 package that would be stuck to the latest v2, v2.9.13 .
> 
> Additionally, I see that on master of `gimme-aws-creds`, it seems they bumped the version to v3 of the sdk. they haven't released a new version of it including this change.

I missed that reply, and I think it does make sense. I'll work on that.
