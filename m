From: "Arun0A" <Arun0A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] astro-language-server: include ts-plugin in package output
Date: Fri, 20 Mar 2026 15:07:11 +0000
Message-ID: <501652.c4098802547@nixpkgs.nixlore.dev>
In-Reply-To: <501652@nixpkgs.nixlore.dev>
References: <501652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501652#issuecomment-4098802547
X-GitHub-Login: Arun0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from what i understand, this PR includes the ts-plugin in the package output so that editors can properly register the Astro extension with ts_ls/vtsls, the change looks straightforward.

seems reasonable to include this for better runtime functionality.
