From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Sat, 27 Jun 2026 05:03:56 +0000
Message-ID: <535889.c4815330406@nixpkgs.nixlore.dev>
In-Reply-To: <535889@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#issuecomment-4815330406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many people just don't update for a good while if their config does not evaluate. So if some electron app they are using is marked insecure because of a dependency being marked insecure they just sit on an old version for a while until the maintainer does something.
Also what am I supposed to do if there is no new release for the application? Bump electron-builder manually?
