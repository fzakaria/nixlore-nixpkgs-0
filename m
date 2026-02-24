From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Tue, 24 Feb 2026 17:25:05 +0000
Message-ID: <487081.c3953615275@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3953615275
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. That should work but this is more complete
(I inadvertently left out a setsid that I removed when testing)

[tests-notty-sighup.patch](https://github.com/user-attachments/files/25526706/tests-notty-sighup.patch)
