From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 10:10:07 +0000
Message-ID: <450570.c3389190999@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3389190999
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that whenever possible we should update/patch packages to use CMake 4.x
> but CMake 3.x is not EOL and still receiving updates from CMake (e.g. recently-released 3.31.9)

I think the argument for removal was that it *will* be EOL during the lifetime of 25.11 and we can't make such a change on the stable branch then. At least that's what I understood.
