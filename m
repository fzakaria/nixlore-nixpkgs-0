From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: show live Ninja build log
Date: Tue, 08 Dec 2026 14:34:16 +0000
Message-ID: <597538.c7520260243@nixpkgs.nixlore.dev>
In-Reply-To: <597538@nixpkgs.nixlore.dev>
References: <597538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597538#issuecomment-7520260243
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please target `master`. Even though torch rebuilds a lot of downstream packages we prefer to iterate on master as staging cycles would be too annoying.
