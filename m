From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.8.3 -> 25.3.0
Date: Sun, 30 Nov 2025 23:50:48 +0000
Message-ID: <466097.r3522729740@nixpkgs.nixlore.dev>
In-Reply-To: <466097@nixpkgs.nixlore.dev>
References: <466097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466097#pullrequestreview-3522729740
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

overall it compiles and runs on x11, but I did tested it on wayland and it panicked due to a lack of wayland dependencies, maybe next weekend I can give you a hand figuring out how to get it to work under Wayland.
