From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: assertion is too restrictive (especially since `entryManagement.migrations`)
Date: Tue, 06 Oct 2026 16:10:47 +0000
Message-ID: <570809.c6020427317@nixpkgs.nixlore.dev>
In-Reply-To: <570809@nixpkgs.nixlore.dev>
References: <570809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570809#issuecomment-6020427317
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be curious to know the gaps. Outside of populating passwords, which will never be accepted as upstream supported, what else is missing?

I don't like patching upstream the way the provisioning patches do, which is part of my dislike of kanidm-provision.
