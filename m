From: "0xf09f95b4" <0xf09f95b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: add meta.identifier.cpeParts to a batch of packages
Date: Mon, 02 Feb 2026 08:24:15 +0000
Message-ID: <484003.c3833669836@nixpkgs.nixlore.dev>
In-Reply-To: <484003@nixpkgs.nixlore.dev>
References: <484003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484003#issuecomment-3833669836
X-GitHub-Login: 0xf09f95b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your thorough reviews!

@infinisil: You caught 3 CPEs that were deprecated :( Seems like a search in a local copy of the CPE database is not enough, or at least one always also needs to check for deprecation status or in the online search when multiple CPEs/vendors match...
