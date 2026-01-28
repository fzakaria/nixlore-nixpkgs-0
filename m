From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: set default package version to 1.8
Date: Wed, 28 Jan 2026 22:08:31 +0000
Message-ID: <476894.c3814181390@nixpkgs.nixlore.dev>
In-Reply-To: <476894@nixpkgs.nixlore.dev>
References: <476894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476894#issuecomment-3814181390
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we should move towards the default being unset, and thus requiring users to set the version. They have to do this constantly anyway.
