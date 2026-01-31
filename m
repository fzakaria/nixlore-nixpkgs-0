From: "akrantz01" <akrantz01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.3
Date: Sat, 31 Jan 2026 23:54:23 +0000
Message-ID: <485210.c3829675300@nixpkgs.nixlore.dev>
In-Reply-To: <485210@nixpkgs.nixlore.dev>
References: <485210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485210#issuecomment-3829675300
X-GitHub-Login: akrantz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building correctly with 2025.12.2 and appears to start up correctly. However, there's an issue with outposts (external or embedded): goauthentik/authentik#19878. Probably best to wait till that's resolved before merging.
