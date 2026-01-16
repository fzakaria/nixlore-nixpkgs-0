From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix CS7035 error in azure-activedirectory-identitymodel for .NET 9
Date: Fri, 16 Jan 2026 17:27:20 +0000
Message-ID: <480750.c3761066774@nixpkgs.nixlore.dev>
In-Reply-To: <480750@nixpkgs.nixlore.dev>
References: <480750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480750#issuecomment-3761066774
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, yeah, they may be the same. I'm working off nixos-25.11 so I didn't see this. Thanks!

It should be backported to 25.11 in #480189, and it appears to be fixed in hydra as of today.
