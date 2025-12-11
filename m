From: "fdinel" <fdinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kdenlive: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Thu, 11 Dec 2025 04:49:32 +0000
Message-ID: <469503.c3640102385@nixpkgs.nixlore.dev>
In-Reply-To: <469503@nixpkgs.nixlore.dev>
References: <469503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469503#issuecomment-3640102385
X-GitHub-Login: fdinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry if maybe I sounded rude which really wasn't my intention and maybe I wasn't clear in my previous post. I understand that this is closed as a dupe.

Maybe I misunderstand the real issue and correct me if I'm wrong, but I think that the issue can be fixed by adding a `wrapGAppsHook` dependency as mentioned in [issue 149812 comments](https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1793628573) which, again correct me if I'm wrong, this package does not seem to implement.

Many thanks.
