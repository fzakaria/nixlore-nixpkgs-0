From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: disable slow fixupPhase
Date: Tue, 17 Mar 2026 05:08:15 +0000
Message-ID: <499650.c4072371130@nixpkgs.nixlore.dev>
In-Reply-To: <499650@nixpkgs.nixlore.dev>
References: <499650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499650#issuecomment-4072371130
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

further poking at this does seem like things get symlinked slightly weird, closing this particular PR. I do wonder if there's some other way to make this work faster though.
