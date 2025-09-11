From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 4.0.2 -> 5.0.0
Date: Thu, 11 Sep 2025 22:18:17 +0000
Message-ID: <442180.c3282805342@nixpkgs.nixlore.dev>
In-Reply-To: <442180@nixpkgs.nixlore.dev>
References: <442180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442180#issuecomment-3282805342
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sudoer777 please test if it's working for you.
> 
> On the "Browse" page I'm getting this error:
> 
> ```
> File: /home/runner/work/spotube-plugin-musicbrainz-listenbrainz/spotube-plugin-musicbrainz-listenbrainz/src/common/recommendations.ht
> Line: 238, Column: 17
> Runtime error: nullObject
> Message: Calling method [$sub_getter_] on null object [data].
> ```
> 
> but other features I tested seem to be working

Same error at Browse but everything else seems fine.
Nice to finally have this released!
