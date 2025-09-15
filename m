From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abseil-cpp_20250{1,5}: drop
Date: Mon, 15 Sep 2025 20:06:10 +0000
Message-ID: <443133.c3293733965@nixpkgs.nixlore.dev>
In-Reply-To: <443133@nixpkgs.nixlore.dev>
References: <443133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443133#issuecomment-3293733965
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage out of curiosity why staging ? if they were unused, i assume rebuild count should be 0 ?

I wanted to do it on `master`, but then realized that #442836 had not reached `master` yet.
