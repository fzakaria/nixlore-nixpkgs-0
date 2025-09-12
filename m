From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp-bin: called with unexpected argument 'cfg'
Date: Fri, 12 Sep 2025 08:14:17 +0000
Message-ID: <442254.c3284238999@nixpkgs.nixlore.dev>
In-Reply-To: <442254@nixpkgs.nixlore.dev>
References: <442254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442254#issuecomment-3284238999
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

floorp-bin isn't compatible (yet) with `programs.firefox`. firefox-bin is, right? 
As it applies equivalent to floorp-bin, in which case the fix should be rather easy.
