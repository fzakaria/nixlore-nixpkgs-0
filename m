From: "changchinlan" <changchinlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby3.3-mathematical
Date: Tue, 14 Oct 2025 11:04:29 +0000
Message-ID: <451485.c3401260217@nixpkgs.nixlore.dev>
In-Reply-To: <451485@nixpkgs.nixlore.dev>
References: <451485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451485#issuecomment-3401260217
X-GitHub-Login: changchinlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```log
CMake Error at CMakeLists.txt:19 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
