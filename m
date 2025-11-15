From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 33.0 -> 33.1
Date: Sat, 15 Nov 2025 16:56:12 +0000
Message-ID: <461186.c3536671767@nixpkgs.nixlore.dev>
In-Reply-To: <461186@nixpkgs.nixlore.dev>
References: <461186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461186#issuecomment-3536671767
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance of this being backported to unstable/25.05? We (BuildStream) need it for BuildStream 2.6.0 (and https://github.com/NixOS/nixpkgs/pull/458634), as its currently broken due to Protobuf 33.0, and we need Protobuf 33.1.
