From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] app2unit: fix missing runtime dependency
Date: Sat, 24 Jan 2026 21:26:39 +0000
Message-ID: <483200.c3795531852@nixpkgs.nixlore.dev>
In-Reply-To: <483200@nixpkgs.nixlore.dev>
References: <483200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483200#issuecomment-3795531852
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a commit that adds the `withTerminalSupport` argument to the package (default: `true`).
