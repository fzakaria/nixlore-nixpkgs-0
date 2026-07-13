From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terminal-notifier: refactor
Date: Mon, 13 Jul 2026 22:15:48 +0000
Message-ID: <533878.c4963286032@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878#issuecomment-4963286032
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation has changed since my last comment: moonraker now builds on Darwin (a dbus fix reached master), while pinchflat started failing for an unrelated reason (its dependency hex currently fails to build on Darwin). I am looking into it.
