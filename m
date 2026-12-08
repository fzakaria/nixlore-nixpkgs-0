From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Firefox: 161.0.1 -> 162.0; nss_latest: 3.133 -> 3.134
Date: Tue, 08 Dec 2026 23:55:49 +0000
Message-ID: <599384.c7535188052@nixpkgs.nixlore.dev>
In-Reply-To: <599384@nixpkgs.nixlore.dev>
References: <599384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599384#issuecomment-7535188052
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But devedition has already missed an entire major version cycle and now 163 requires 3.135. What's the preferred approach here, a local override like I tried to do in #595795, or add an `nss_literally_latest`?
