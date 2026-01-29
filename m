From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_37: remove, electron_37-bin: mark as insecure
Date: Thu, 29 Jan 2026 10:07:07 +0000
Message-ID: <485007.c3816670277@nixpkgs.nixlore.dev>
In-Reply-To: <485007@nixpkgs.nixlore.dev>
References: <485007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485007#issuecomment-3816670277
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange @networkException I removed the unused conditionals in the chromium expr in a way which shouldn't cause rebuilds. Let me know if you want this done in any other way.
