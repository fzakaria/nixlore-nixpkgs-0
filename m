From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: fix login and UI issues
Date: Fri, 27 Mar 2026 19:49:44 +0000
Message-ID: <504206.c4144875359@nixpkgs.nixlore.dev>
In-Reply-To: <504206@nixpkgs.nixlore.dev>
References: <504206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504206#issuecomment-4144875359
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this in favor of #502940 as it was submitted earlier. 

I have verified locally that the approach in the other PR (adding `glib-networking`) is sufficient to fix the TLS/login issues.
