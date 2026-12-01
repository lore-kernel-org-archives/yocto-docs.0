Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13559.1796138583072442269
 for <docs@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 07:23:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GynTzbtZ;
 spf=pass (domain: gmail.com, ip: 209.85.167.170, mailfrom: twoerner@gmail.com)
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-53c156ba662so6807658b6e.1
        for <docs@lists.yoctoproject.org>; Tue, 01 Dec 2026 07:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138582; x=1796743382; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GCKF6ZNjEVXoMbiHeBgG4XpxyVtD1lfdk7UuSngl2q8=;
        b=GynTzbtZHs/+O9TNwGNs1f3w5Z3RJRYeZs6MppnYOR3KjoVB4o3/MNHkHEfgIKBdiW
         BluRvU7G5s6j5TttVX04iEPwonEbr8ag5B9mJrDsT6biD41P6DgjAseSPF/0Ic48UW0Z
         SNkz2wKbKeBpQAWuIAaufHFZLOT/NV2gZPj4Lz2I05cTFsJQOJkl4uIYYdAt8N3etCi3
         AqJmxvJEeKADQst/BREViGcprYu0jaLd1A4LdMvP+7U8adIbICehvg3drCYC+K8YiRbg
         4QQ0vL+pTmKpmpwUYpe/BeY44KXErhVDzxee4yxTNSwOA3dIm3yW75uvCRqhF/TY+tfn
         yZVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138582; x=1796743382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GCKF6ZNjEVXoMbiHeBgG4XpxyVtD1lfdk7UuSngl2q8=;
        b=wVb8zuF9Ogsc7mpCkoyb5F98e0Vh9WMqbY6e63Q6fKFXwBNU9Gu0NwsNIo27AfIWyh
         d6j3wFotIdUW8voWiADiVS1UNTf8MxJLEi0+g2v+8Du95rkayuLjGjnxAbT4Yr8uXZH6
         WYAc6gqniO8Z8BY3hb8rdOQ/ixHituboPXtpsA9GieLV8cEiAQSAuJqTxHeE7TmF9qMV
         bk4lV1VIPMn/f0kMnnPzo1ue982+5u1pKRfGYRfveh9xssSxPuZ0iP79Q68zMp25wz5W
         O6AweEnv1KaXlzE4JNqRcOJSyd6vkp9K1qrngMs187+ni5FT6Md24/X6Ew9KUkERLcWz
         YanQ==
X-Gm-Message-State: APuU4Z/7WB3nLOLb+v905QiyI65l07KHfarvDC2BJIXzJS5+orPyLuUh
	3rz26+m7LmUgkRS9gtZvyHknisisey0iCfsNt9OC72EPGV629gRWFaw4kXC8VQ==
X-Gm-Gg: AZFdTZe0i9wmPBFzXj/Lk+g9xvRM6Yd9PV2DZ287HnG2BxeKSXGUfiSWT7y+ScAmFs4
	En1oYicE08wL6wBquV3QwYeKfk3ydRczkwafqewWFprlpxykoUIHlcbg6hFi6PmB5Eo6APhaJJX
	RHW0my3CSYiPssRrUlWVLt5JPCCszhoze/4vsVGEYYtl4+X2R59g4hx0/aJQMzSldsjqANE0+ws
	YPti4b0QrYgWO+HOkvEZqiqOlGQxk4vz6Ydm7htYqRkNoWk5MuaGEts86WRmM5+m2j6P7ZOmLqw
	qlZJCJeyklH44opZdYjEr4CtALBK3ASl77IFqDx8ErI0/L+aKX636XtOhrByhmY+ees7ilbhRzb
	0rOOR06VepjWY96gPjcZ4eZ4ZzqmikHT9JJVf1Mxfaq7GIVOKLGsCd6qcgzj2LhkEYJdHyYKsub
	STaL25mLxjqqnE9f4pN1NJlIgroDcWODnaYvjYWbo8BIfwEglZG8xVihHEAJ7/TotUsW7Z/dN69
	NTKTyY5Syx9RCyRFIjiuhvbh8IHHjLBC53EFL38SS6Y5boENPCEZuiuZ0P0mlniiVmiEjYs2Zr9
	ilclDkgvRCNEIDgHAsbe+5uPrDdx9jGPx3jQHX39+Prs3gWT1wU7BZhq7ZJFfvDG5dmbqVIDKGb
	Nkzy05pGMiimXC3o9IRMGbJ4Db5pcgTA=
X-Received: by 2002:a05:6808:4f1f:b0:4bc:fbd4:2a43 with SMTP id 5614622812f47-57a0bb6eea6mr42907074b6e.41.1796138582143;
        Tue, 01 Dec 2026 07:23:02 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31929223sm27818249b6e.1.2026.12.01.07.22.59
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:22:59 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 01/16] brief-yoctoprojectqs: state the language of the blocks that are not BitBake
Date: Tue,  1 Dec 2026 10:22:34 -0500
Message-ID: <20261201152251.2742634-2-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261201152251.2742634-1-twoerner@gmail.com>
References: <20261201152251.2742634-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 01 Dec 2026 15:23:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10860
Content-Type: text/plain; charset="utf-8"

The manuals are moving to a default of bitbake for code blocks, so a
BitBake block needs no language and every other block needs one. This
gives the blocks in this manual that are not BitBake their language.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 documentation/brief-yoctoprojectqs/index.rst | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/documentation/brief-yoctoprojectqs/index.rst b/documentation/brief-yoctoprojectqs/index.rst
index 45c058c762d1..9729c1f1c2c1 100644
--- a/documentation/brief-yoctoprojectqs/index.rst
+++ b/documentation/brief-yoctoprojectqs/index.rst
@@ -305,7 +305,9 @@ an entire Linux distribution, including the toolchain, from source.
        can download these artifacts faster than you would be able to build them.
 
        To use such mirrors, enable the
-       :ref:`ref-fragments-core-yocto-sstate-mirror-cdn` fragment::
+       :ref:`ref-fragments-core-yocto-sstate-mirror-cdn` fragment:
+
+       .. code-block:: console
 
           $ bitbake-config-build enable-fragment core/yocto/sstate-mirror-cdn
 
@@ -371,7 +373,9 @@ layer>`:
     adds the :yocto_git:`meta-raspberrypi </meta-raspberrypi>` BSP
     layer.
 
-    First, clone the layer next to the other layers::
+    First, clone the layer next to the other layers:
+
+    .. code-block:: console
 
       $ git clone -b &DISTRO_NAME_NO_CAP; https://git.yoctoproject.org/meta-raspberrypi ../layers/meta-raspberrypi
 
-- 
2.50.0.173.g8b6f19ccfc3a

