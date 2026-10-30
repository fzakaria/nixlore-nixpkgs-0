From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: 4.2.0 -> 4.2.1
Date: Fri, 30 Oct 2026 20:09:22 +0000
Message-ID: <580917.c6532470284@nixpkgs.nixlore.dev>
In-Reply-To: <580917@nixpkgs.nixlore.dev>
References: <580917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580917#issuecomment-6532470284
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I don't remember details. 🤔 so for future benefit we'd better convert this package to by-name?

That'd certainly make my life a bit easier. I'm happy to do it if you'd merge it. I think the official guidance was to limit manual migrations to decrease review burden on committers (in favor of the automated migration project, though not sure where we are on that with the demise of the nixpkgs team).
