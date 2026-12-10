Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12344.1796869246717106817
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Cu3M+0Ip;
 spf=pass (domain: gmail.com, ip: 209.85.160.175, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5365d26ccbdso16554831cf.0
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869246; x=1797474046; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IiffO7f1XFu6v8OOaZcN+hYWLM1dj5qkowbygn04lu0=;
        b=Cu3M+0Ipm8Q7RyPgikzqiVwN0ScVRNsKuzJG2DW8eomCuqwqkpEPZesIn7QMpFs6Hy
         +lr1srtrZBpZQV+B+kTgp7nqNgTWpPzG6NiSDqlKteNRb/e+rIk5xq11OEu/H5DteIQt
         wQLLbmnLEDzaK/My4O7HboBDSU1f6DNVCoGy4uqDWydjJi9dMPQoJ0Hr7kyurIGli4tg
         /JHOn5VNkUKzTCaIfhgyZOK091/Vmw0j+eSBfS3xM1dwAxmSev1iX54rcn/+aNvxt7pa
         +r1X9C9utWRHk/289Cde4wiC9ainRIukfTg45YO3gisTOfFt0fwgTt7TW7vmv89p75pF
         BW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869246; x=1797474046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IiffO7f1XFu6v8OOaZcN+hYWLM1dj5qkowbygn04lu0=;
        b=1ThnHKJT7gnKK2ipuBiV0HCtxdN+zryT0xkR3BK7TVm9ZwgDpHadXY2ug0JlcXxN65
         LZriaVZQfH1Vw7pz5mOCcKHBOYBU3aTSLSE919wjwXQlpkitbwVUxAi3qxNIN8iJ7Ljy
         nThHfWut0XEBE3YfwojKrUU6pXe4t4uLgS/0LQXU5+k1xFStlF/WxMt1HGUNzCAtimiT
         GdLIU2csNcwkJs1pLYG1haM4+jTfcuNxGkB31HWH3FHHy9AJKsmV1NG2vZoqg0dLTcvE
         uAa/796V4Hy1GQm3zHWFtlYBRWnNi1WBaDFX4bEO1pR/wSIcdDt/EVJrTG3o5VlvnBsA
         3bdA==
X-Gm-Message-State: APuU4Z/4qiXtuR/LpZWV+zamV5EFqjodvfYWhXdtJ2T0D6ToVKJhpryh
	MTJRFlBshKihXsVjQJ3utHnX4xxkv93W6sV7GKtRf3AfeoJHcmYLHr7L8/qYyA==
X-Gm-Gg: AZFdTZdkXpc1g1ee3PLbQlDYxYYcG50RuK8irx10SJizLrmTd1Ipk2/sHronzDw4tf7
	lxuxBbwFge3E+7k/1jQgUbHA4YEl0w8UlF2HGL/SXXLgavK8Xyx2NGk79bjhSjmhiePoE7/y/KK
	HirACUQcVRWIUjaP2vjtktJ9dB3kQ2Gj4Zb6UW2rX+C/+l9eLmINc9LA0nYh5odKn+YIZyZ+Q0u
	C8KLG1tBhKpS5bN9HWz74Mbo7XDLZJRYUXgMIQtAD5ZW/LV5juO1bKcKQ9Us0NB0dSAljo9Zbvg
	MZCk3iYF50Dz9tYnbdatBuYnI+/v16Dh9px1pgaEifrCj9j63OYmE64+fQQ4e1co86nOlB1A8PN
	b7/rDpAwaMmyg6C2DZoTAtXeMmn5rpGOr5TE2cSmTUKm2A8DWbbdCJZHLdOvh3kD+gNX6SsVmmP
	SrP6WNuk+NcPHWJ7RtgTaWAHIl1RLGR6GgZ07c5cM6EbnBcxKTF9zQ6x2f7QXT3+KB+fVpYIkXi
	WcecpnLlF20x6EA7ntT7P8GagIc4LMlQ6LDFt4zAPfrD+R7nO54D9rp5ygjLzKardPvpm17ehM2
	gnHxVRqka6HRWcI5yTZzPn4ygvSYl3uIhTH7vh5VD6NV01jD8WxZgdz1k94AxfePtW4SY2xNG9S
	YP+nAu9SzCHGNIFxUh/8kR5K7ju63/j2qUPwjPmScnqzJg8c4bQGY
X-Received: by 2002:ac8:5d90:0:b0:537:b9f5:cd69 with SMTP id d75a77b69052e-55e7da98b1emr70686811cf.75.1796869245681;
        Wed, 09 Dec 2026 18:20:45 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.41
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:41 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 17/18] conf.py: default the highlight language to bitbake
Date: Wed,  9 Dec 2026 21:19:53 -0500
Message-ID: <20261210021957.659483-18-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10951
Content-Type: text/plain; charset="utf-8"

Most code blocks in these manuals are BitBake metadata, and a
contributor adding one should not have to remember to say so. Blocks in
any other language state it explicitly.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- no change
---
 documentation/conf.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/documentation/conf.py b/documentation/conf.py
index eba9cfff4a3a..6ce3ed8e956f 100644
--- a/documentation/conf.py
+++ b/documentation/conf.py
@@ -111,6 +111,9 @@ templates_path = ['_templates']
 # List of patterns, relative to source directory, that match files and
 # directories to ignore when looking for source files.
 # This pattern also affects html_static_path and html_extra_path.
+# Code blocks are BitBake unless they say otherwise.
+highlight_language = 'bitbake'
+
 exclude_patterns = ['_build', 'Thumbs.db', '.DS_Store', 'boilerplate.rst']
 
 # master document name. The default changed from contents to index. so better
-- 
2.50.0.173.g8b6f19ccfc3a

