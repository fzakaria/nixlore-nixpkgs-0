From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Tue, 21 Jul 2026 18:41:55 +0000
Message-ID: <539810.c5037745968@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#issuecomment-5037745968
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, in my opinion, by having a backup of old keyring, it should be fine to not gatekeep it. Probably worth of adding a release note for let users know that they can roll back the change if they need to.
