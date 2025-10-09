From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-core: 2.48.2 -> 2.48.4
Date: Thu, 09 Oct 2025 22:26:35 +0000
Message-ID: <448942.c3387667883@nixpkgs.nixlore.dev>
In-Reply-To: <448942@nixpkgs.nixlore.dev>
References: <448942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448942#issuecomment-3387667883
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sorry, I forgot about this PR and opened #449821.
> 
> @GaetanLepage no worries, we're all human. Could you see if you can get `docling-parse` to compile? I've submitted its prerequisites but still there's a compilation error where I can't isolate the cause.

Me neither, it's very weird. It fails in some JSON parsing code. Maybe we should just report it upstream. Open an issue on their repo if you have the time.
