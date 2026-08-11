From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Tue, 11 Aug 2026 09:56:23 +0000
Message-ID: <546715.c5251641115@nixpkgs.nixlore.dev>
In-Reply-To: <546715@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#issuecomment-5251641115
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, both of you, for the thorough review. I learned of `finalAttrs` and some other style practices. I can't believe I forgot the `meta` attribute :facepalm: While adding it, I noticed that `mybuild` doesn't specify a license, so I'll contact the author before we can move forward.
