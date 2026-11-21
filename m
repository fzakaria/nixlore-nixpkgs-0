From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: fix build on MinGW
Date: Sat, 21 Nov 2026 05:28:41 +0000
Message-ID: <591142.c7057943505@nixpkgs.nixlore.dev>
In-Reply-To: <591142@nixpkgs.nixlore.dev>
References: <591142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591142#issuecomment-7057943505
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not be mixing mingw and visual studio like that. What is the failure without the build inputs change?
