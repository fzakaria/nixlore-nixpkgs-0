From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Fri, 12 Sep 2025 13:01:18 +0000
Message-ID: <442115.c3285204843@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3285204843
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is overwhelmed by issues that are actually distribution issues. In this case i tried installing `atomicparsley`, `python313Packages.mutagen` and `python312Packages.mutagen`, but I'm not sure everything is working correctly under the hood, so before opening an issue upstream I want to be sure everything is working correctly on my end, especially since NixOS has many quirks.
