From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.langgraph
Date: Sat, 20 Jun 2026 19:39:12 +0000
Message-ID: <533624.c4759786035@nixpkgs.nixlore.dev>
In-Reply-To: <533624@nixpkgs.nixlore.dev>
References: <533624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533624#issuecomment-4759786035
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. We don't guarantee that you can build an arbitrary package/release if it's not in nixpkgs yet.

#531801 includes `langgraph 1.2.5`

Fixed by #531801
