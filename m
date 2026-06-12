From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] albyhub: 1.22.2 -> 1.23.0
Date: Fri, 12 Jun 2026 17:34:02 +0000
Message-ID: <531083.c4693730878@nixpkgs.nixlore.dev>
In-Reply-To: <531083@nixpkgs.nixlore.dev>
References: <531083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531083#issuecomment-4693730878
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about passthru.tests so hopefully someone else can sanity check that. `nixpkgs-review` finishes quickly so it looks like it stops the test immediately when the daemon logs "http server started" - that's a nice touch.
