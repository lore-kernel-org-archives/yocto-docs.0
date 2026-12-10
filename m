Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12328.1796869211958287409
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IOXeJDEQ;
 spf=pass (domain: gmail.com, ip: 209.85.219.54, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92110499585so13984616d6.0
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869211; x=1797474011; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AeOD1nlz3fqleqxa3X8mciuF/oNbIWhfKcqLv5iaJFs=;
        b=IOXeJDEQppVn8lRzrR3AJSImc84PwuCF12+CRBM+ZCiz0Ab7Aua5uZS4vrw2GnTI5g
         3Y4wSz6M8TdLcafcXAHSYjA+R3lknIXR/Oa2nmnX/VWfq3mKlnRsX2CPGpbhFXZ+GSs4
         MvHQm+c9Gexbm/4xop4jJgYiDWe5i7O2x5Xs9k2XmraXhas7iI91uGKfkKtz+u4qbQLj
         dsUwpoWP5muldlu4jo8UdWHrcZ9W11DWfPiY0LSjvHfjGuj6qUPez+RL/+99z94qfVcT
         SPZhuMPxrw8dvHubz/XZ1Is6VTrQzXfGNukD7Tu24J8P3tJXA6E9pr0dPO4BPq9kMtwF
         7dIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869211; x=1797474011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AeOD1nlz3fqleqxa3X8mciuF/oNbIWhfKcqLv5iaJFs=;
        b=dI5f7Bq+u75O4VWTKZ2IF4w8RMckjeYGk/3LHiUIlT6bkbIQk633NGAWNgXTCAHtIc
         x+9cbljMZdTymJgiTloe/whOVg03Is0zINGI5ySX4F7E8VVPaSSYTFUxYsoe7tH/FPsd
         WUpfXm+e7Pir9ISXP0nUeyosyhR1WS6nvzyRCvnRFBrp1+8cmRt1gfMEdpvWVadcO09m
         8UnTVwweFxYjEFHMlN85Q7bo2Su4BoFp8r+IKdtZMSjo+uE2RcsXBc/qDixpv/5Kg2Nb
         7PCmp2G7dcriCOPw+kozoOo5RZ1bGSwT0STG7VmuSun9bMRgOjTjId/ACqd8lUiQzmCy
         Prbg==
X-Gm-Message-State: AB4q+uFyFZayhqFYS69YyzvWd3oh55mqaMT9nhao4wyRSduxXe0Rn1jY
	S6gA4VDX6G1CdDGkVxQELsfoFmQ25Ah7DNRX59pm2zM84VsuUvg7+v2taqcNXQ==
X-Gm-Gg: AZFdTZdQIc0vAnUFV8UBeML3MY7ZCtp69rlv3Jf4Zf9Q1GsHbwBctjSwzL1ZOxuMZr+
	ndf2xugfk9ByUYctprEf/zVrr2OLM5m+h1o3oetnYrKUXmq2c/sDsOJNACMJkQ//7aupJ6yPqDE
	jYC0MwI1ZTKaocKZszeCNw5VsW7yhSkyXURRH5yLG0FLvkEJTYZ8phmTEOG4rTpLCapYmYBnX/d
	p+Q6qLfBEDYI8A6C4BquuL0C9gk7/EwseJijwBr25sC0c6AgjJc8TNy//XFKRzE6eCALiNZ2NEN
	2iGmk4XQv9B4H7JN2Qiv9VbypEpMHnl4CsBZHCPXFl+G7CGmYF1NY4tiBqG93mcMA2O59Nxjvm8
	g+JpZgDhbTJv9EDkR4h9wjixzYBn72C1ylUcKQe0UD62c6V+W1PFoM2f2MBhU9kxIzyBLOeYoDs
	DIV9FjJXi0LuVbPMNGRjXgApkVQPfpQKlpXinMoEDeonVeOwO/lpajEZ5L00ctMi3lxU7ikwwu4
	7jFkK/S6nfsYC2PYI9BOzkQOfiP8p2b2Ie49jL5vluvIu6y5E6na0JWmkxXlETIeAJq9aYl0HGS
	Tnvh0mSZYrBXNDp2VRpIudm7BhrX0faQftNTu9aApUkjFc9MvsGw+NggqYlSeQpHo1zjDy+bWEx
	Hs44ji+kGPBN5S0PDP+ET6VBXzq2vOOvETQXTY0g6BzM5soME5I1F
X-Received: by 2002:ad4:5c41:0:b0:921:f513:d8dd with SMTP id 6a1803df08f44-923c36c8e78mr74285956d6.40.1796869210884;
        Wed, 09 Dec 2026 18:20:10 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.09
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:10 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 02/18] test-manual/understand-autobuilder.rst: drop trailing JSON commas
Date: Wed,  9 Dec 2026 21:19:38 -0500
Message-ID: <20261210021957.659483-3-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10936
Content-Type: text/plain; charset="utf-8"

Both excerpts end in the comma that separates them from the next entry
in config.json, which keeps them from being valid JSON on their own.
Drop it so they can be shown as JSON.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- new: lets the two excerpts be shown as json, as asked in review
---
 documentation/test-manual/understand-autobuilder.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/documentation/test-manual/understand-autobuilder.rst b/documentation/test-manual/understand-autobuilder.rst
index e6549060765b..8a76072f6550 100644
--- a/documentation/test-manual/understand-autobuilder.rst
+++ b/documentation/test-manual/understand-autobuilder.rst
@@ -30,7 +30,7 @@ example could be ``qemux86-64`` which looks like::
                      "IMAGE_FSTYPES:append = ' wic wic.bmap'"
                     ]
         }
-   },
+   }
 
 And to expand that, you need the ``arch-qemu`` entry from
 the ``templates`` section, which looks like::
@@ -52,7 +52,7 @@ the ``templates`` section, which looks like::
                "EXTRACMDS" : ["${SCRIPTSDIR}/checkvnc; DISPLAY=:1 oe-selftest ${HELPERSTMACHTARGS} -j 15"],
                "ADDLAYER" : ["${BUILDDIR}/../meta-selftest"]
          }
-   },
+   }
 
 Combining these two entries you can see that ``qemux86-64`` is a three step
 build where ``bitbake BBTARGETS`` would be run, then ``bitbake SANITYTARGETS``
-- 
2.50.0.173.g8b6f19ccfc3a

