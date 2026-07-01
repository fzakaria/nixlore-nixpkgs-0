From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anydesk: version 8.0.2 fails to install, and not listed in downloads on the provider website
Date: Wed, 01 Jul 2026 09:16:01 +0000
Message-ID: <537193.c4852579664@nixpkgs.nixlore.dev>
In-Reply-To: <537193@nixpkgs.nixlore.dev>
References: <537193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537193#issuecomment-4852579664
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! This should already be fixed by #518524 , which was merged into master. There's an open backport for release-26.05 here: #535865

Once that's merged this should be resolved.
