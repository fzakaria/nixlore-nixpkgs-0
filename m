From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Tue, 26 Aug 2025 02:22:28 +0000
Message-ID: <436766.c3222339540@nixpkgs.nixlore.dev>
In-Reply-To: <436766@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#issuecomment-3222339540
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair. Nixpkgs prefers source builds whenever possible, but on the other hand, this is just a font. If it isn't doable, then I guess a binary build is fine, as long as `meta.sourceProvenance` is set.
