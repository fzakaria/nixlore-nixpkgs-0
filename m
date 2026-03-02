From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 02 Mar 2026 19:05:23 +0000
Message-ID: <495637.c3986290709@nixpkgs.nixlore.dev>
In-Reply-To: <495637@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#issuecomment-3986290709
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > "Create one commit for each logical unit."
> 
> Sure thing, but before I shuffle commits around, are you happy with the end-result as is or do you need me to make more changes (other than cleaning up the history)? I did spin-up a test-vm and smoke tested devpi-server with and without plugins.

The PR is hard to understand in its current state. Organizing it into a series of logical steps (as commits) will help.

I need to call in someone with more experience in services and they should have a nice, clean picture laid out before them.
