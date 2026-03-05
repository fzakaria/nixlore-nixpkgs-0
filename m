From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eden: ui theming does not work
Date: Thu, 05 Mar 2026 20:44:37 +0000
Message-ID: <494154.c4007671026@nixpkgs.nixlore.dev>
In-Reply-To: <494154@nixpkgs.nixlore.dev>
References: <494154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494154#issuecomment-4007671026
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears that eden conditionally builds theming support depending on whether the required libraries are present at build time

This *definitely* isn't the case... you just need some theming plugin installed at runtime.
