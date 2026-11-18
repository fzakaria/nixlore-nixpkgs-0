From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: python3Packages.sqlalchemy<2.0 EOL
Date: Wed, 18 Nov 2026 17:36:51 +0000
Message-ID: <541099.c6986474454@nixpkgs.nixlore.dev>
In-Reply-To: <541099@nixpkgs.nixlore.dev>
References: <541099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541099#issuecomment-6986474454
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last package (irrd) has been updated for a bit now upstream, still waiting for a release, will bump and drop sqlalchemy 1.4 soon. Maybe a little close to the release cycle, but if this takes longer than expected it should still be fine to drop 1.4 in stable afterwards as a backport I think.
