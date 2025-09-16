From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite3-to-mysql: 2.4.2 -> 2.4.5
Date: Tue, 16 Sep 2025 20:22:52 +0000
Message-ID: <443202.r3231576486@nixpkgs.nixlore.dev>
In-Reply-To: <443202@nixpkgs.nixlore.dev>
References: <443202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443202#pullrequestreview-3231576486
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer depends on `types-python-dateutil`, and `typing-extensions` is limited to  `python_version < "3.11"`
