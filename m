From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Sat, 07 Mar 2026 23:42:43 +0000
Message-ID: <489310.c4017670233@nixpkgs.nixlore.dev>
In-Reply-To: <489310@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#issuecomment-4017670233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the method documented in the `aws-cloudformation-languageserver` repository to install it: [INSTALLATION.md](https://github.com/aws-cloudformation/cloudformation-languageserver/blob/main/INSTALLATION.md?rgh-link-date=2026-03-05T20%3A49%3A28Z)

Yeah, because building it from source for the average consumer is probably a bit overkill and takes a bit to long, but we, as the distro, could do it, right? Can you try that? If it doesn't work out we can keep the binary download but I think we should really try it at least.
