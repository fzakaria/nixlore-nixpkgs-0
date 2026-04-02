From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] Nextcloud updates
Date: Thu, 02 Apr 2026 12:41:32 +0000
Message-ID: <505698.c4177595814@nixpkgs.nixlore.dev>
In-Reply-To: <505698@nixpkgs.nixlore.dev>
References: <505698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505698#issuecomment-4177595814
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, since the twofactor_admin entry is missing entirely for NC 33 on stable, I opted to leave it missing, rather than adding a new entry.

The sole reason it didn't exist was that there was no release for nc33, so IMHO it's fine to just add it now.
