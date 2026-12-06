From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/acme: default keyType policy
Date: Sun, 06 Dec 2026 02:59:25 +0000
Message-ID: <597512.c7450351959@nixpkgs.nixlore.dev>
In-Reply-To: <597512@nixpkgs.nixlore.dev>
References: <597512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597512#issuecomment-7450351959
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Lucas, thanks a bunch for the explanation.

From a consitency standpoint that makes sense, of course.

For my part, i run a lot of NixOS containers and therefore have thought about situations running into Let's Encrypts rate limiting issues when rebuilding containers, but this (upstream changing e.g. keytype defaults) might have indeed become a problem in certain situations, weren't it for you guys consideration for issues like this one while developing the module. Love it.

Personally, i'm good with closing the issue.

Again, thank you for your reply.
