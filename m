From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: add patch to "fix" maven versions
Date: Fri, 22 May 2026 17:07:05 +0000
Message-ID: <522916.c4520971912@nixpkgs.nixlore.dev>
In-Reply-To: <522916@nixpkgs.nixlore.dev>
References: <522916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522916#issuecomment-4520971912
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > +1 for submitting this patch upstream then :-)
> 
> Can you do that?

Sorry, not enough energy/time at the moment.

> We probably can't wait until upstream makes the change (and a new release?) because Nixpkgs Maven is very old and we need to move forward with PR #497416. So we either need to update the `mvnHash` or patch `pom.xml` soon. The nice thing about patching `pom.xml` is that it can be done before/independently of the Maven update.

Yes, let's get this merged.
