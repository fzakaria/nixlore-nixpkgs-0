From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: journalctl spam
Date: Thu, 19 Feb 2026 07:48:09 +0000
Message-ID: <486164.c3925230646@nixpkgs.nixlore.dev>
In-Reply-To: <486164@nixpkgs.nixlore.dev>
References: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164#issuecomment-3925230646
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@slice thanks for your response, that's very helpful! With respect to "ideal solution", I don't have enough experience in this area to know what's ideal (maybe someone else can chime in here), but a *minimal* nice solution might be to have the stdout log level be adjustable via flags or environment variables (so I can choose whether stdout/journal sees all the debug info, just errors, nothing at all, etc.) :)
