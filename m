From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell: patch to use host gjs, set strictDeps
Date: Sun, 31 May 2026 14:37:31 +0000
Message-ID: <526179.c4587026549@nixpkgs.nixlore.dev>
In-Reply-To: <526179@nixpkgs.nixlore.dev>
References: <526179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526179#issuecomment-4587026549
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to https://github.com/NixOS/nixpkgs/pull/526178, the gjs located by `find_program` is used as runtime exec path.
