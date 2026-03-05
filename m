From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security review team
Date: Thu, 05 Mar 2026 14:50:43 +0000
Message-ID: <494349.c4005615208@nixpkgs.nixlore.dev>
In-Reply-To: <494349@nixpkgs.nixlore.dev>
References: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349#issuecomment-4005615208
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a another thing to add to this, is would major browsers like google-chrome be added to this list?

Unfortunately as of now we don't have the resources to review browser PRs - there's a lot of activity there and the workload would just be too much for us.

> It is a different scope than what it is defined here, we might want to adjust the documentation or the term used here to avoid the confusion. 

Thanks for the note, I will change the language here.

> Quick note on the list: it might make sense to also add nftables and the code related to the security.wrappers

I agree that both are important, we'll discuss internally with @infinisil whether we have the resources to do this.
