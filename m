From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Wed, 24 Sep 2025 08:23:48 +0000
Message-ID: <444295.c3327173858@nixpkgs.nixlore.dev>
In-Reply-To: <444295@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#issuecomment-3327173858
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had to include `WordList/*.txt` to `package-data`. Otherwise, the package would not find the files.
