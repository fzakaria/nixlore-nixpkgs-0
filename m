From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: unpin Python
Date: Wed, 29 Jul 2026 12:01:28 +0000
Message-ID: <547039.c5117441122@nixpkgs.nixlore.dev>
In-Reply-To: <547039@nixpkgs.nixlore.dev>
References: <547039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547039#issuecomment-5117441122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we had the time here to wait for a maintainer to sign this off and are not in a hurry. It works with Python 3.13 still and Python 3.14 reduces the closure size by a lot on a typical system and we really want this, but it could have waited another 3 hours, too.
