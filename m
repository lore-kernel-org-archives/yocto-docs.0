Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12390.1796869247847614410
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zgKqgtHK;
 spf=pass (domain: gmail.com, ip: 209.85.219.53, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91c847584b8so5345286d6.0
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869247; x=1797474047; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L0wME1WzXljWHWSnY/2SJZOLxzd5ksS0+O+pkEgs/5E=;
        b=zgKqgtHK8pzFeL5HdjEZoCuEsSG4tgJiLnzDh293y72KvBSX3fU/NxXtnIkQuIFjtl
         jqTDnkReHZ5MZrAwaOumV4/bjF3ERE6xnJgrVwJgm1RP3siOrfm2HSYxXdzSPnbneckr
         Tco59dfhGQ5rLFt1zshyBUFGwoKkpxNFMw4K+NNnbKJYqh6IMDxPtHAUpKelThzp0CFz
         xRN6eeoIQ9n0SrE3jtWDCJifa1mkd1Pb+JtZ0f5GTXR5j689OZ5n3czZ8mbTc2m3DD8H
         EAzhkQIUbn+ADySa0GnCl3Mg3ZO3NXb6g60l7aMxGlnniGKRfACRx4Ajj4+1s0H9FEHf
         sjnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869247; x=1797474047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L0wME1WzXljWHWSnY/2SJZOLxzd5ksS0+O+pkEgs/5E=;
        b=v0EhkTak8eULts+fd+AGouKOge+MzQy9i1gG82u5xLQ7T2e28SmErGYROIW+uWXmKX
         GdAVzq6glGAbBBJUlpJxszAS8QzR8SN46QftsFWiM79MmfLGXBvs+plrWnUMVMtFoFZQ
         D/ezWBkUYXwlHuYtTQYwbPVZsGoDSOOLTA8B11SZAbMoCcD+kEua7AYnniddPYUA1Yd/
         ttT49NFxGFpvg6LvVnzUWJiYhk/FqufsxBb/YpLO1mv5W8XNhJjghm7gYGOkndYWHVwI
         Ihn3LUHvBIogrxc0kAaJ7uuUGPUc/UC1tiz3paCnpchBxjZ8W8F1GQY0rPOayMTL6xxS
         UK+A==
X-Gm-Message-State: AB4q+uFVnMsx5pb9e4jSscSKpRl2+LT7NTm5hLRb4leRHKQv2v1oZX/f
	iqmYGoYIY1rkc6WCwE8fd2f4gVd+cNNUtyZVZHZYgKiC5C3uMs3JWIP9DTG/9g==
X-Gm-Gg: AZFdTZdZoAGUMGrNhMPkJfmosQ2RlFS4x3ZhGB5Q9aYvT6JEXJxDlacW4I8BmOwtllE
	FQ2g9mRyTgR8DZ0CQlU4Hxoum1CWx9kY+OaufDQ0b5P7rf5Zm5w92WCoCeLvdXy8YA4iTmu+0/D
	zcxgoKpi5zX6iW2gUJTo7+B3pygDn6CMuRfyp1RxQ0KjZtByrY6oYt/X1recZ6dCwlEScjD37VR
	o/2iCHgRG8w5mQhwxZNVGn0uOtQkIV25Ty/5Lm/9+My4wtqSCo4YexFgERY4wZqlIk/8nuCsfVH
	vSb/UlIe5paP9eru8vENY9q+YSixTCs56SP99SZwlu+3z5Xw1MX6lPIIjzcahMGbJ7d7o5/4sgs
	JCtQUy1YQGyN/A3WndvTMDyTgq4EuK5LznPFj4mEPQHxGBCyael3Ii3XqtlALvDTYBrkpPP5RTa
	tnDk0chN4xG0hyUOhTfc7e0jtdvM0S7q5PSpLXkgRZuj58TmDa+k7gWA52hcyhvMXWjdWkIv2Gw
	vX2A1JQqSH2WbolI+/dD5nua38rqc0VfATVriwLB6pdLWu244l6Ota+YGkxawCHCN2q6WHFfPQp
	GQz2uqzcBnrQcGtgTsxT4jvPoYBKxzmZt0PIu3BRwDnHdousCngwnJj8DBEnaKqhu+12uIjuHWB
	1syVHuToCzbEC9KdcWi4LYQjSUNvixus=
X-Received: by 2002:a05:6214:4b13:b0:921:7c97:3f9d with SMTP id 6a1803df08f44-923d271e6c6mr24240036d6.15.1796869246795;
        Wed, 09 Dec 2026 18:20:46 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.45
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:46 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 18/18] standards: describe how a code block states its language
Date: Wed,  9 Dec 2026 21:19:54 -0500
Message-ID: <20261210021957.659483-19-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10952
Content-Type: text/plain; charset="utf-8"

The manuals highlight a code block as BitBake unless it says otherwise,
which is a rule a contributor can only discover by reading conf.py.
Write it down, along with the languages the other blocks use and what to
do with a block the BitBake lexer cannot read.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- link the Pygments lexer list, ask for short names, and show what a
  literal block looks like, as asked in review
---
 documentation/standards.md | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/documentation/standards.md b/documentation/standards.md
index 152a90923401..6ef54a424499 100644
--- a/documentation/standards.md
+++ b/documentation/standards.md
@@ -134,6 +134,38 @@ Note that only "absolute" paths (starting with a '/') are allowed. The root
 directory of that path is documentation/, that is, :doc:`/bsp-manual/index`
 points at documentation/bsp-manual/index.rst.
 
+### Code blocks
+
+A code block is highlighted as BitBake unless it says otherwise, because
+most of the code in the manuals is BitBake metadata. That includes a
+literal block, the indented block that follows a paragraph ending in
+`::`:
+
+    Add the following to your `local.conf` file::
+
+       IMAGE_INSTALL:append = " strace"
+
+A block of anything else states its language with the `code-block`
+directive:
+
+    .. code-block:: console
+
+       $ bitbake core-image-minimal
+
+The language is the short name of a lexer from the
+[Pygments lexer list](https://pygments.org/docs/lexers/). Use the
+language the block actually is, not the one it resembles. A session with
+a prompt is `console`, a script without one is `shell`, and a listing of
+paths or program output is `text`.
+
+If the BitBake lexer cannot read a valid BitBake block, show it as `text`
+and say why in a comment above it, so it can be switched back once the
+lexer is fixed:
+
+    .. Shown as text: the Pygments BitBake lexer misreads this block.
+
+    .. code-block:: text
+
 ## Adding screenshots
 
 The preferred format for adding screenshots is
-- 
2.50.0.173.g8b6f19ccfc3a

