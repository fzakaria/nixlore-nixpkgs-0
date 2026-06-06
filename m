From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: 3.3.20 -> 3.3.21
Date: Sat, 06 Jun 2026 03:23:19 +0000
Message-ID: <528640.c4637218739@nixpkgs.nixlore.dev>
In-Reply-To: <528640@nixpkgs.nixlore.dev>
References: <528640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528640#issuecomment-4637218739
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528640`
Commit: [`56dc2b2ec61033f79b03cc26e388ec39d161af96`](https://github.com/NixOS/nixpkgs/commit/56dc2b2ec61033f79b03cc26e388ec39d161af96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56dc2b2ec61033f79b03cc26e388ec39d161af96..pull/528640/head))
Merge: [`b20dac5db961ee6bb9489ac608190b07e7e7d009`](https://github.com/NixOS/nixpkgs/commit/b20dac5db961ee6bb9489ac608190b07e7e7d009)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27051132781

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- notesnook

---

notesnook
<pre>ID = 4
--
Path = 4.hfs
Type = HFS
Physical Size = 306618368
Method = HFS+
Cluster Size = 4096
Free Space = 3145728
Created = 2026-06-01 07:47:29
Modified = 2026-06-01 07:47:32

  0%      5% 21 - Install Notesnook/Notesnook.app/Contents/Resources/app.asar                                                                      11% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         17% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         22% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         27% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         34% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         42% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         49% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         58% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         67% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         75% 180 - Install Notesnook/Notesnook.a . ersions/A/Resources/icudtl.dat                                                                          85% 238 - Install Notesnook/Notesnook.app . /A/Resources/it.lproj/locale.pak                                                                              97% 274 - Install Notesnook/Notesnook.a . aries/libvk_swiftshader.dylib                                                                         99% 650 - Install Notesnook/Notesnook.ap . pak:com.apple.cs.CodeSignature                                                                          Everything is Ok

Folders: 168
Files: 168
Alternate Streams: 420
Alternate Streams Size: 843465
Size:       301471411
Compressed: 131243922
chmod: cannot access &#x27;Notesnook.app&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- notesnook

---

notesnook
<pre>ID = 4
--
Path = 4.hfs
Type = HFS
Physical Size = 300072960
Method = HFS+
Cluster Size = 4096
Free Space = 3145728
Created = 2026-06-01 07:49:28
Modified = 2026-06-01 07:49:30

  0%     12% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         23% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         37% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         48% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         62% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         71% 180 - Install Notesnook/Notesnook.a . ersions/A/Resources/icudtl.dat                                                                          78% 226 - Install Notesnook/Notesnook.a . urces/es_419.lproj/locale.pak                                                                         85% 253 - Install Notesnook/Notesnook.app . /A/Resources/pl.lproj/locale.pak                                                                              93% 274 - Install Notesnook/Notesnook.a . aries/libvk_swiftshader.dylib                                                                         99% 373 - Install Notesnook/Notesnook.app . ng:com.apple.cs.CodeRequirements                                                                             Everything is Ok

Folders: 168
Files: 168
Alternate Streams: 420
Alternate Streams Size: 843471
Size:       294920773
Compressed: 124765870
chmod: cannot access &#x27;Notesnook.app&#x27;: No such file or directory</pre>
