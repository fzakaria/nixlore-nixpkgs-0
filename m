From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: use jemalloc from Nixpkgs
Date: Wed, 06 May 2026 23:41:50 +0000
Message-ID: <517400.c4392998979@nixpkgs.nixlore.dev>
In-Reply-To: <517400@nixpkgs.nixlore.dev>
References: <517400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517400#issuecomment-4392998979
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jemalloc is used mostly just on linux

https://github.com/astral-sh/ruff/blob/e990dfd069fceef96f797b46161ef78862608449/crates/ty/Cargo.toml#L47-L48
