From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 4.4.1-stable -> 4.5-stable
Date: Tue, 16 Sep 2025 19:12:39 +0000
Message-ID: <443435.c3300016464@nixpkgs.nixlore.dev>
In-Reply-To: <443435@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435#issuecomment-3300016464
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niklaskorz would you mind confirming the problem with the update script?

Can confirm it fails without the fix, added the fix inbetween the 4.5 init and the godot default version change
