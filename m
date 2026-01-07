From: "naomieow" <naomieow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiru: init at 6.6.0
Date: Wed, 07 Jan 2026 14:18:34 +0000
Message-ID: <467929.c3719098136@nixpkgs.nixlore.dev>
In-Reply-To: <467929@nixpkgs.nixlore.dev>
References: <467929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467929#issuecomment-3719098136
X-GitHub-Login: naomieow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything that @claymorwan said should have been addressed now.

As for the other problems, the 153 Error was fixed in v6.4.6 so I could update the PR to a version that has the fix. 

I have chased back the webSecurity stuff, no definitive answer yet but it doesn't seem like anything breaks when it is enabled.
