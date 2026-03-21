From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: gradle fetchDeps overriding url
Date: Sat, 21 Mar 2026 19:26:12 +0000
Message-ID: <501643.c4104074710@nixpkgs.nixlore.dev>
In-Reply-To: <501643@nixpkgs.nixlore.dev>
References: <501643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501643#issuecomment-4104074710
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shiven0504 Thank you for the work! But simply removing the url is probably not enough to build the program. I need to either patch their build script not to access this url or override this url to a file or a new url
