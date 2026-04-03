From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Fri, 03 Apr 2026 17:10:32 +0000
Message-ID: <506152.c4184307704@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4184307704
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also the commit https://github.com/JetBrains/intellij-community/commit/8a4d4e0a09fc5faa9b321b61eee5956bf672327d where they changed the `installers.cmd` entrypoint in their Docker-based build tooling to use Bazel now.
