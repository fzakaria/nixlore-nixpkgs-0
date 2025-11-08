From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sat, 08 Nov 2025 09:02:17 +0000
Message-ID: <459626.c3506215958@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#issuecomment-3506215958
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing and I was unable to change the iwad directory through the interface, many buttons didn't do anything and return error 2 in terminal. I set up the iwad directory using the env variable but still got error 2.
Looks like it is broken on darwin unfortunately.
