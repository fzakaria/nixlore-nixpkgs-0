From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: unvendor libfreehand
Date: Fri, 12 Jun 2026 11:48:00 +0000
Message-ID: <527474.c4690966965@nixpkgs.nixlore.dev>
In-Reply-To: <527474@nixpkgs.nixlore.dev>
References: <527474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527474#issuecomment-4690966965
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look like in 2014 I just could not care enough about vendored or separately packaged libfreehand (library upstream is also TDF). And it is a format support thing, so shouldn't have too many implications when not touching this format. 

Running the build of Still/Fresh/Collabora now (I believe Qt versions should behave the same as the corresponding base versions)
