From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtrack: 2025.1.86199 -> 2025.3.116116
Date: Thu, 12 Feb 2026 14:02:34 +0000
Message-ID: <480506.c3891140622@nixpkgs.nixlore.dev>
In-Reply-To: <480506@nixpkgs.nixlore.dev>
References: <480506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480506#issuecomment-3891140622
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully tested the upgrade from 2025.1. However, I had to clear the cookies because otherwise I got a 401 page accompanied with this log message:

>  [OAuthTokenAuthenticator       ] [@] Got invalid Hub token: Bearer 1770905635471***. Error: Token signature is malformed: Token signature is invalid
