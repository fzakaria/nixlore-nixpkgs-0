From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notesnook: 3.3.5 -> 3.3.8
Date: Sat, 31 Jan 2026 18:40:14 +0000
Message-ID: <484759.c3829031445@nixpkgs.nixlore.dev>
In-Reply-To: <484759@nixpkgs.nixlore.dev>
References: <484759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484759#issuecomment-3829031445
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a little check so it doesn't pull the hashes when the version stays the same. This should save some resources :)
