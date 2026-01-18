From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Sun, 18 Jan 2026 06:58:02 +0000
Message-ID: <481126.c3764991137@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3764991137
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felixsinger Yes, these two commands allow redmine to be started. Thanks!

Then, if I run `systemctl stop redmine` and try to start it again, the error is still there. That's perhaps the same behavior you describe above.
