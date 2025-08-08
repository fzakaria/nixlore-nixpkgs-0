From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.49.0 -> 0.54.0 + split up + relicense
Date: Fri, 08 Aug 2025 10:38:59 +0000
Message-ID: <431976.c3167419369@nixpkgs.nixlore.dev>
In-Reply-To: <431976@nixpkgs.nixlore.dev>
References: <431976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431976#issuecomment-3167419369
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot that we've changed server components to AGPLv3 in `0.53.0`, I guess we should at least split server and client-side packages, possibly just 1 package per component.
