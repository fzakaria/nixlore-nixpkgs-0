From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocketchat-desktop: 4.13.0 -> 4.14.0
Date: Mon, 13 Apr 2026 09:20:35 +0000
Message-ID: <509408.c4235273747@nixpkgs.nixlore.dev>
In-Reply-To: <509408@nixpkgs.nixlore.dev>
References: <509408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509408#issuecomment-4235273747
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ordinary update. I quickly tested the execution of the application. Everything seems fine.

The [feature](https://github.com/RocketChat/Rocket.Chat.Electron/blob/4.14.0/docs/corporate-certificate-configuration.md) to control the used CA certificates is noteworthy. But as before, we just use the system/bundled CA stores.

@NixOS/nixpkgs-merge-bot merge
