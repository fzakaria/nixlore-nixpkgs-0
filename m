From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: group backups by repository
Date: Fri, 14 Nov 2025 16:30:23 +0000
Message-ID: <456723.c3533574207@nixpkgs.nixlore.dev>
In-Reply-To: <456723@nixpkgs.nixlore.dev>
References: <456723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456723#issuecomment-3533574207
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in this as well. Some of the services I run have both files on disk and databases for which I want to use `command`. That means different restic invocations but it would be useful to be able to have them in the same service.
