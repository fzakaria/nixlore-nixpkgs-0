From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: pkgsStatic.postgresql fails to build since #428430
Date: Thu, 09 Jul 2026 21:22:31 +0000
Message-ID: <429535.c4929650851@nixpkgs.nixlore.dev>
In-Reply-To: <429535@nixpkgs.nixlore.dev>
References: <429535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429535#issuecomment-4929650851
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #531315, we marked `pkgsStatic.postgresql` as broken. We only intend to support `pkgsStatic.libpq` for the time being.
