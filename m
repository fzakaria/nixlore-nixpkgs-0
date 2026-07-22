From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfixtools: pcre -> pcre2
Date: Wed, 22 Jul 2026 11:34:43 +0000
Message-ID: <532824.c5045285677@nixpkgs.nixlore.dev>
In-Reply-To: <532824@nixpkgs.nixlore.dev>
References: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824#issuecomment-5045285677
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this clears the `reasonable level of understanding` :shrug: thats why i approved it 

> When output from automated tooling is used in contributions, a contributor must establish confidence in that output. This can be achieved by establishing confidence in the correctness of the tooling’s logic, manual review of the included output, or using further automation to verify the output

@jerith666 manually inspected the changes, he tested the output and we even worked on running the upstream tests now as part of the package 

But no idea how this gets decided at the end and i personally as a non user of this package are also fine with just removing it from nixpkgs.
