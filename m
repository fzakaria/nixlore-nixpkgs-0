From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] path-of-building: replace with rusty-path-of-building
Date: Fri, 31 Oct 2025 11:22:52 +0000
Message-ID: <456983.c3472608056@nixpkgs.nixlore.dev>
In-Reply-To: <456983@nixpkgs.nixlore.dev>
References: <456983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456983#issuecomment-3472608056
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~For me this does not work, it loads as a black image. When I had this problem with the old version I could set `QT_QPA_PLATFORM xcb` to fix it but that does not seem to work here (considering it is meant for wayland, probably not the smartest thing to try either way)~~

It works now, I was killing it too quick.
