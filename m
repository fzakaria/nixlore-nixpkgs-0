From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails3: init at 3.0.0-alpha2.106
Date: Tue, 30 Jun 2026 15:39:18 +0000
Message-ID: <528511.c4845317739@nixpkgs.nixlore.dev>
In-Reply-To: <528511@nixpkgs.nixlore.dev>
References: <528511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528511#issuecomment-4845317739
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But there are good reasons to support multiple versions of python (even if it is a big pain) is there a good reason we would need both wails v2 and wails v3 in nixpkgs rather than updating the existing wails package once wails v3 is actually released?
> 
> If there's a good reason it might be hard to tell for people that aren't using the application.

Because I very much doubt v2 support will be dropped the second v3 releases. There will be older applications still using v2. And newer ones using v3. I could reach out to the creator of wails on wether this is the case to know for sure.
