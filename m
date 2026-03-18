From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-25.11] dotnet: march 2026 releases
Date: Wed, 18 Mar 2026 01:55:45 +0000
Message-ID: <500779.c4079109329@nixpkgs.nixlore.dev>
In-Reply-To: <500779@nixpkgs.nixlore.dev>
References: <500779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500779#issuecomment-4079109329
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The clr loader issues are sus

clr-loader has been broken forever on 25.11.  It was recently fixed on master, but not backported.
