From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Sun, 08 Mar 2026 11:00:56 +0000
Message-ID: <497817.c4018840436@nixpkgs.nixlore.dev>
In-Reply-To: <497817@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#issuecomment-4018840436
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build protoc-gen-js
@ofborg build mozc
@ofborg build fcitx5-mozc
@ofborg build bant
@ofborg build perf_data_converter
@ofborg build verible
@ofborg build envoy
@ofborg build tensorflow-probability

@ofborg build python3Packages.jaxlib
@ofborg build python3Packages.tensorflow

@ofborg build tensorflow-lite
