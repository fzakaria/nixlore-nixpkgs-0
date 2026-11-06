From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_9.vmr: fix aarch64-linux build issue
Date: Fri, 06 Nov 2026 19:22:38 +0000
Message-ID: <583766.c6693420306@nixpkgs.nixlore.dev>
In-Reply-To: <583766@nixpkgs.nixlore.dev>
References: <583766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583766#issuecomment-6693420306
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we find the pablodraw failure in a log somewhere?  I'm not having any luck.  I'm not against cherry-picking this fix if it's breaking things, but I'd like to see an example of a failure (even if it's intermittent), and I'd like to test it in master, since nixpkgs-review is practical for this sort of change.
