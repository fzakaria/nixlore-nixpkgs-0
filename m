From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsoup: null pointer deference on libsoup via /auth/soup-auth-digest.c through "soup_auth_digest_authenticate" on client when server omits the "realm" parameter in an unauthorized response with digest authentication
Date: Tue, 08 Sep 2026 19:14:39 +0000
Message-ID: <488465.c5590475587@nixpkgs.nixlore.dev>
In-Reply-To: <488465@nixpkgs.nixlore.dev>
References: <488465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488465#issuecomment-5590475587
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsoup_2_4` unstable: https://github.com/NixOS/nixpkgs/pull/529295 (dropped)
`libsoup_2_4` 26.05: marked as vulnerable
