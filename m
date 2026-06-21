From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-language-server: init at 0.9.0
Date: Sun, 21 Jun 2026 22:24:57 +0000
Message-ID: <523679.c4763473640@nixpkgs.nixlore.dev>
In-Reply-To: <523679@nixpkgs.nixlore.dev>
References: <523679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523679#issuecomment-4763473640
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the preference here?

I... Don't know. The structuredAttrs ratchet is terribly implemented IMO. I'm inclined to manually override that check, but ask on the development channel on matrix if whoever's responsible for it knows what to do here.
