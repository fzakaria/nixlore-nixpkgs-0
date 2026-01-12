From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: famistudio: crash on trying to open a file
Date: Mon, 12 Jan 2026 05:03:50 +0000
Message-ID: <479233.c3736894476@nixpkgs.nixlore.dev>
In-Reply-To: <479233@nixpkgs.nixlore.dev>
References: <479233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479233#issuecomment-3736894476
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally you fix this with `wrapGAppsHook3`, but this package looks less straightforward.
