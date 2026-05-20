From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttv: drop
Date: Wed, 20 May 2026 15:12:15 +0000
Message-ID: <516747.c4499796127@nixpkgs.nixlore.dev>
In-Reply-To: <516747@nixpkgs.nixlore.dev>
References: <516747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516747#issuecomment-4499796127
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: You added the "wait for branch-off" label, but I don't understand why we should wait with merging this. lttv doesn't build in the master branch; isn't it better to get the throw message now, and in the stable branch, instead of a build failure?
