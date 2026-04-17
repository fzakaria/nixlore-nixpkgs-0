From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-oxide: init at 0.3.32
Date: Fri, 17 Apr 2026 22:11:52 +0000
Message-ID: <510942.c4271618509@nixpkgs.nixlore.dev>
In-Reply-To: <510942@nixpkgs.nixlore.dev>
References: <510942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510942#issuecomment-4271618509
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the `sourceRoot` thing was a mistake: `chmod: cannot access 'source/source': No such file or directory`. Are you sure we need it at all?
