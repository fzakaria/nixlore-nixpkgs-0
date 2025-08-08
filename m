From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8..10}.vmr: enable separateDebugInfo
Date: Fri, 08 Aug 2025 17:19:47 +0000
Message-ID: <432003.c3168784513@nixpkgs.nixlore.dev>
In-Reply-To: <432003@nixpkgs.nixlore.dev>
References: <432003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432003#issuecomment-3168784513
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~There's currently a problem with this where the debug info is being stripped after it's split.~

fixed
