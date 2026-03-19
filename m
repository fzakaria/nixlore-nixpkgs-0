From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel-agent: add dataDir option
Date: Thu, 19 Mar 2026 11:39:40 +0000
Message-ID: <500866.r3974504479@nixpkgs.nixlore.dev>
In-Reply-To: <500866@nixpkgs.nixlore.dev>
References: <500866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500866#pullrequestreview-3974504479
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This will prevent duplication by defining both `dataDir` and `environment.DATA_DIR`.
