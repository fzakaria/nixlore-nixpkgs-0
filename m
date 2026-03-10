From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_2: init at 13.2.0
Date: Tue, 10 Mar 2026 15:08:47 +0000
Message-ID: <498523.c4032152202@nixpkgs.nixlore.dev>
In-Reply-To: <498523@nixpkgs.nixlore.dev>
References: <498523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498523#issuecomment-4032152202
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you verify the tests.redists-unpacked and tests.redists-installed atrributes in the package set build?

Also, would you diff the keys of the manifest to see if any new packages were added?
