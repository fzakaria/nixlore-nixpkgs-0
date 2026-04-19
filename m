From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SpiceDB: SPICEDB_DATASTORE_CONN_URI is leaked on startup logs
Date: Sun, 19 Apr 2026 09:16:33 +0000
Message-ID: <510503.c4275583936@nixpkgs.nixlore.dev>
In-Reply-To: <510503@nixpkgs.nixlore.dev>
References: <510503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510503#issuecomment-4275583936
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has been fixed for unstable in #510155. Stable shouldn't be affected as the version is `1.47.1`.
