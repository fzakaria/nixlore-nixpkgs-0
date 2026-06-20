From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Sat, 20 Jun 2026 22:06:30 +0000
Message-ID: <510662.c4760121186@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#issuecomment-4760121186
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will test this all later (as I do not currently have a spare home server to do so, will need some tests as well), but I incorporated everyone's feedback, meaning I'd like some early feedback on the course I am taking. I am not sure if going with a mautrix-telegram**-go** package is the way to go, but it got suggested by @NickCao so I am going with this. As said before, pretty rough quick refactor, but pushed anyway since I am not sure if this is desirable.
