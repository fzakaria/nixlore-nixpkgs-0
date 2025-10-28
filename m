From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter324: drop
Date: Tue, 28 Oct 2025 22:35:33 +0000
Message-ID: <456062.c3458833003@nixpkgs.nixlore.dev>
In-Reply-To: <456062@nixpkgs.nixlore.dev>
References: <456062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456062#issuecomment-3458833003
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested ente-auth and all my logins are gone.
On another machine I opened stable ente-auth, my logins are there, opened this nightly ente-auth and they are gone as well (opening stable doesn't bring them back), so it's definitely caused by this update.
It still shows account email, so I'm not logged out. There were no relevant warnings or errors in the terminal. I'm investigating.
