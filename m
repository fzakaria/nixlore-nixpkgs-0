From: "MonaMayrhofer" <MonaMayrhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Wed, 12 Nov 2025 10:28:48 +0000
Message-ID: <428369.c3521209836@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3521209836
X-GitHub-Login: MonaMayrhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeesh, this is becoming a chore, so many updates :D

I think that for now it might be wise to merge this PR, and then do the update to 0.13 later, because I don't know if we would make it into 25.11 in time... 

While I fully agree with https://github.com/NixOS/nixpkgs/issues/417177#issuecomment-3518074201 because exactly that use case is what brought me to create this PR in the first place, i think I'd need @nagisa's guidance before doing so, because I am not familliar with nixpkgs idioms regarding such multi-version things.

Also I think that a version split should belong in a separate PR, no?

So for now I am awaiting what @nagisa's opinion on these two topics are, before doing any further changes.
