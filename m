Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12341.1796869240609335969
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IP2Bzt8i;
 spf=pass (domain: gmail.com, ip: 209.85.219.41, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921e822b7f1so20871826d6.3
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869240; x=1797474040; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/52mUElPG0+GVBY03ZfqiWt2q0456tII60Ov6sS0BBE=;
        b=IP2Bzt8iCEy8KKwlOJMWOvX1wgeJN/zi5gi5VuKNjLkCZYpBEoYTn6YDvK8FLmAndR
         Ua3+cso0d3NfAaRMvusSppFSm2DPvZxTae2RBbf+qFGL2GvVvxnuPoc2zdIZQv75shNs
         C0n8chwsIbE503rgluXRfMlIyd8U0yao538sOeOKtf+2fR8R9IDX+gIaq2WEv0eQURrl
         2KJK3vQtPA4kDCdwtKy2bWlIrfK7pl/+IBL0RhtfqfB85Ap4vdF0aHoJaiQ0sCUEey3A
         v2xtFqfKq2dM3tIdFWUknQJjur9eSMjzVShM2YZuhkFfPHsT4Z8Ye2jMTmtUC0vhFm22
         RHlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869240; x=1797474040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/52mUElPG0+GVBY03ZfqiWt2q0456tII60Ov6sS0BBE=;
        b=qVLvzQisQs/Sfufpo8EUEB9BJ6C9bA0fBClqoWg4BDBpqxi1WrocpHQ6MMfJkJl0jy
         /O2mZMTpQs1BhkE4j0maaaIPuNtZmULibBYf2YykItkc1R9+2Lf3VEdwJfeWr2R8gX/5
         /bE2LtTnYFdy/cSBRRpAII26x3Jo8YkePrWaxvG5AskdPL3XKt6731aaVxmDyHQan1ls
         rJsg/Sdwq7+TsiuFEdHwVjoC7KKiPHg1IBwh+gnCLOZZ4MJ5pz4Q5hGho7NeD5IAlFbE
         jv2LvyivzpvLnyx2dxPZoZcNyDp0bNs1YrWiWDmfuQmrK2BVAaFrCYuVuAH8U0/mIgYd
         QKeQ==
X-Gm-Message-State: AB4q+uEOFhJuKPMC7++S88BS3buVkNDqxZBp4Mq2UkNXr4LXIB5WG0vY
	TGVZl3gMq+kwuj3jOmR6viyY1hk/6zK+3w2y68bcBaoG8F0f4hoOYgbwLFQ4bg==
X-Gm-Gg: AZFdTZdTPIeAc3jybBQGhVNxKi9NRkWLuX6fgfgmtXT7zVP6uRsxOdw9eIOWM+C7Zbf
	4970nei/ctGaAwUi8oJW0GhL+gqOPlgPC7iTPLxJdOD0NV8wEXWTu6U00EKp0M/9lMUw/dHOhVT
	V23DJMpa6u/kjrsh4pJxZWTegHDXJETksnkrFyRVTczbGU68QJ70UV2UMCL09KKgtdNOuWy2SEW
	ww5n/QR737r58nKLRx0nL/eHtRQbK4iaVMAAsZiid8r72OgCAffbhyBSjgn1pXek3obhe4wx7iX
	CKBbogSgRmeNAx6X75Nn1F6YonT6t8Nwccv0zwh9e886qKauuNK5isFA2eG9EYe2n/rDsWHILpp
	y7vnlakdgMUXY432mNaHKGUTD0x8FGd98F7vqXdFERE/zGhUJIWqemjF+oDd8kQTXSLYedoiPEd
	BjzPZlik7bk3W6sDyg0zzuBKzSbd2FAWvj2KTmPZCciHfPnGQYdARajjz/ph9OYDxlgXdy/m/Zr
	vowD7KazFct4rfJMwNfcg+LNfV5POfyxhuCbeblSIsxYarnuKjidKesQ5940mZX+5/gsyvhJoMw
	t/QcRzFd4KsYhpEcUSj6gL6gEMofMOxZhvKk2t7r8h0/ZPlPPvlC0c5VjpOsDSxYjKTyJKSpLll
	8yq/weArBRzMRTgLJGALa2tbwXdjBr9cW
X-Received: by 2002:a05:6214:4303:b0:91e:b505:c2b7 with SMTP id 6a1803df08f44-923c371de0dmr69207836d6.53.1796869239639;
        Wed, 09 Dec 2026 18:20:39 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.36
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:36 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 15/18] docs: show the examples the BitBake lexer misreads as text
Date: Wed,  9 Dec 2026 21:19:51 -0500
Message-ID: <20261210021957.659483-16-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10949
Content-Type: text/plain; charset="utf-8"

Pygments' BitBake lexer reports errors in a few valid BitBake examples,
which would fail the build once BitBake is the default highlight
language. Show them as text, each with a comment saying why, so they can
be switched back once the lexer reads them.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- no change
---
 documentation/ref-manual/classes.rst   |  6 +++++-
 documentation/ref-manual/variables.rst | 30 +++++++++++++++++++++-----
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/documentation/ref-manual/classes.rst b/documentation/ref-manual/classes.rst
index 196a8a69edab..7d22277b447d 100644
--- a/documentation/ref-manual/classes.rst
+++ b/documentation/ref-manual/classes.rst
@@ -679,7 +679,11 @@ See :oe_git:`devicetree.bbclass sources
 for further variables controlling this class.
 
 Here is an excerpt of an example ``recipes-kernel/linux/devicetree-acme.bb``
-recipe inheriting this class::
+recipe inheriting this class:
+
+.. Shown as text: the Pygments BitBake lexer misreads this block.
+
+.. code-block:: text
 
    inherit devicetree
    COMPATIBLE_MACHINE = "^mymachine$"
diff --git a/documentation/ref-manual/variables.rst b/documentation/ref-manual/variables.rst
index f34ff8bcfa72..2187c7c73bb7 100644
--- a/documentation/ref-manual/variables.rst
+++ b/documentation/ref-manual/variables.rst
@@ -1585,7 +1585,11 @@ system and gives an overview of their function and contents.
       with the current machine.
 
       If one wants to have a recipe only available for some architectures
-      (here ``aarch64`` and ``mips64``), the following can be used::
+      (here ``aarch64`` and ``mips64``), the following can be used:
+
+      .. Shown as text: the Pygments BitBake lexer misreads this block.
+
+      .. code-block:: text
 
          COMPATIBLE_MACHINE = "^$"
          COMPATIBLE_MACHINE:arch64 = "^(aarch64)$"
@@ -1600,7 +1604,11 @@ system and gives an overview of their function and contents.
       The third is for matching all machines whose :term:`MACHINEOVERRIDES`
       contains one override which is exactly ``mips64``.
 
-      The same could be achieved with::
+      The same could be achieved with:
+
+      .. Shown as text: the Pygments BitBake lexer misreads this block.
+
+      .. code-block:: text
 
          COMPATIBLE_MACHINE = "^(aarch64|mips64)$"
 
@@ -9609,7 +9617,11 @@ system and gives an overview of their function and contents.
 
       By default this variable is empty, meaning no files are excluded.
 
-      Example usage::
+      Example usage:
+
+      .. Shown as text: the Pygments BitBake lexer misreads this block.
+
+      .. code-block:: text
 
          SPDX_FILE_EXCLUDE_PATTERNS = "\\.patch$ \\.diff$ /test/ \\.pyc$ \\.o$"
 
@@ -11461,7 +11473,11 @@ system and gives an overview of their function and contents.
       are not conflicting and that they are supported.
 
       The BitBake configuration file (``meta/conf/bitbake.conf``) defines
-      :term:`TUNE_FEATURES` as follows::
+      :term:`TUNE_FEATURES` as follows:
+
+      .. Shown as text: the Pygments BitBake lexer misreads this block.
+
+      .. code-block:: text
 
          TUNE_FEATURES ??= "${TUNE_FEATURES:tune-${DEFAULTTUNE}}"
 
@@ -12455,7 +12471,11 @@ system and gives an overview of their function and contents.
 
       For recipes with dot-separated versions, inherit the
       :ref:`ref-classes-upstream-stable-release-point` class to generate this
-      variable automatically. For other versioning schemes, set it directly::
+      variable automatically. For other versioning schemes, set it directly:
+
+      .. Shown as text: the Pygments BitBake lexer misreads this block.
+
+      .. code-block:: text
 
          UPSTREAM_STABLE_RELEASE_REGEX = "^10\.2p\d+$"
 
-- 
2.50.0.173.g8b6f19ccfc3a

