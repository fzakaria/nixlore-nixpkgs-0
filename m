From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sat, 20 Jun 2026 18:36:33 +0000
Message-ID: <528966.c4759597539@nixpkgs.nixlore.dev>
In-Reply-To: <528966@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#issuecomment-4759597539
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any possibility that we would want to have the server component of this in nixpkgs? Maybe we should name this `traceway-cli` and if we package the server it would be just `traceway`.
We could also do the inverse - `traceway` and `traceway-server`, but it feels like the server should be the primary thing
