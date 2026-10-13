From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Tue, 13 Oct 2026 08:11:10 +0000
Message-ID: <498572.c6141234083@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-6141234083
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lveneris does this build for you? Version 0.19.2 seems to require Chromium 155, which requires LLVM-24. I've been trying to build this locally, have succeeded so far with these dependencies, but still running the Helium build to find out what fails next 😄 

Also, I'd be happy to help testing this, as I've been using Helium on a daily basis for a few months now on NixOS.
