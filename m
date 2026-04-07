From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: escape environment.variables values
Date: Tue, 07 Apr 2026 16:52:54 +0000
Message-ID: <507648.c4200770968@nixpkgs.nixlore.dev>
In-Reply-To: <507648@nixpkgs.nixlore.dev>
References: <507648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507648#issuecomment-4200770968
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone is going to have a setup that relies on the values being unescaped, so regardless of what the default should be, this should probably have a release notes entry.
