From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustdesk: Screen share not working.
Date: Tue, 04 Aug 2026 09:23:20 +0000
Message-ID: <531906.c5177077877@nixpkgs.nixlore.dev>
In-Reply-To: <531906@nixpkgs.nixlore.dev>
References: <531906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531906#issuecomment-5177077877
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@secretmango @igoutta, could you try `rustdesk-flutter` 1.4.9 (from this PR: #541451) to check if it's specific to the `sciter` version?

I will try to reproduce the bug in a build with debug to get a clearer stacktrace, but I won't have much time to investigate until later this month.
