From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyairtable: init at 3.1.1
Date: Sun, 10 Aug 2025 21:47:46 +0000
Message-ID: <427230.c3172914671@nixpkgs.nixlore.dev>
In-Reply-To: <427230@nixpkgs.nixlore.dev>
References: <427230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427230#issuecomment-3172914671
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this intended to be used as a python library (and on of the `pyairtable` cli)? Otherwise you may move it to `pkgs/by-name` and use `buildPythonApplication`
