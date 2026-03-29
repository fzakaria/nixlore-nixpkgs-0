From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Sun, 29 Mar 2026 13:56:36 +0000
Message-ID: <485812.c4150211219@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4150211219
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried JBR with the idea 2025.3 yesterday and saw no crashes. Can you share the full core dump and your idea info?

https://github.com/user-attachments/assets/6c352e45-5d91-4dbf-b8c8-300baf378740
```
IntelliJ IDEA 2025.3.3
Build #IU-253.31033.145, built on February 20, 2026
Source revision: 212d61deaf3a8
Licensed to Ao Li
Subscription is active until March 7, 2027.
For educational use only.
Runtime version: 25.0.2+1-b329.72 amd64 (JCEF 137.0.17)
VM: OpenJDK 64-Bit Server VM by JetBrains s.r.o.
Toolkit: sun.awt.wl.WLToolkit
Linux 6.18.19
NixOS 26.05 (Yarara); glibc: 2.42
GC: G1 Young Generation, G1 Concurrent GC, G1 Old Generation
Memory: 12048M
Cores: 24
Registry:
  ide.experimental.ui=true
  maven.packagesearch.enabled=false
Non-Bundled Plugins:
  al.aoli.intellijdirenv (0.3.3)
  com.selvejj.selvejj (0.4.2)
  org.antlr.intellij.plugin (1.25)
  com.github.catppuccin.jetbrains (3.5.3)
  PythonCore (253.31033.145)
  DevKit (253.31033.143)
  com.intellij.ideolog (253.28294.259)
  org.jetbrains.plugins.spotbugs (1.2.8)
  IdeaVIM (2.30.0)
  AntSupport (253.28294.251)
  org.intellij.scala (2025.3.39)
  org.plugin.dot.id (1.5.4)
  jd-intellij (0.8.1)
  com.facebook.ktfmt_idea_plugin (1.3.0.62)
  Pythonid (253.31033.145)
  com.intellij.nativeDebug (253.31033.74)
  org.pastalab.fray.idea (0.7.3)
  com.github.catppuccin.jetbrains_icons (1.13.1)
  nix-idea (0.4.0.18)
  izhangzhihao.rainbow.brackets (2025.3.8)
  com.github.copilot (1.6.1-243)
Kotlin: 253.31033.145-IJ
Current Desktop: niri
```
