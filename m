From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript_7: remove $out/bin/tsgo
Date: Mon, 07 Sep 2026 16:17:07 +0000
Message-ID: <560917.c5573311736@nixpkgs.nixlore.dev>
In-Reply-To: <560917@nixpkgs.nixlore.dev>
References: <560917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560917#issuecomment-5573311736
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks for the suggestion!
I initially thought this deprecation was the best time to drop the old symlink, but I agree a warning is too weak.

I addressed your feedback in a separate [commit](https://github.com/NixOS/nixpkgs/pull/560917/commits/0d7d82b7c93e4f89b8cbbcddc799c7af2360457f). If I should refine anything further or squash the commits myself, please let me know.
