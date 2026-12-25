Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32045.1798227847712558709
 for <docs@lists.yoctoproject.org>;
 Fri, 25 Dec 2026 11:44:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=be5tJHWh;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: vgharaee@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so34305475e9.0
        for <docs@lists.yoctoproject.org>; Fri, 25 Dec 2026 11:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227846; x=1798832646; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cq/s7Ke5oPH7UZqi/FqU25/8UZaPO5A5DcQhd4h9M8g=;
        b=be5tJHWhSFPI2w31oQFgtYAJ4Oin4r9EspDRJzUi78qEES8zKqhwW05FCWU237lNWy
         kkSf3X438pfE7tHOcFCo5OKlgkqL2QGX0oJjOICn1Vvo2PSfxGUMsTOrhFC3bM+xMHZE
         mN+88uqVXk3kaeJWwJWhcMuiEEqJ5OFx3guWcusIIzpDKtRoUJ4Pq3JnOZfzQj0J416F
         ty0fZE03fc57NRMhVMgtAGa3t6gnyF6SLFVF9cWU/7mSgVreUgUSXiNmwvUd8eroteLe
         1PAzuQBOv5ff0W1/cpo8psC/SgoD3ERju/gra96BVS74Z8R9+c74HI3wxpts2JHix42J
         VZ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227846; x=1798832646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cq/s7Ke5oPH7UZqi/FqU25/8UZaPO5A5DcQhd4h9M8g=;
        b=HZ7oqzaaB3b3iqQczFGJYfgy1FF5MOwj/SE6nNXg4pTWMUN7leMZeVY2jJXtDzahVO
         REjavT9vi3+OAZSRI5p0eZleZ/JGUapQ4bL9IxK7kQqAQdkXCrDEFizRNGC9KyS+75jj
         ZhaKN8TojMZKfspEYa5sepTg+EVNKPvsnQQshEdq+l4t1r9Ritn+lYox0Zvt7vVeXUMZ
         qI7/RdYJWNMK4pbYVJ1xienVsOK0KKo+BOTKx/YFcuV6SI2oFjJIJu1EJOF2Cqf7yQTv
         V+C4v1FCRGAilvOcV75ROAkadmq86q+9iBYjv97ZkLR0V1WjQ7twYl+nZ5ai6pvr0CC/
         r3bw==
X-Gm-Message-State: AB4q+uEJleVeq1ToPO9sNqM24mqmR2zBDDzjuuBB8tAZq1feBvcfAA/Z
	fQ2si4SnxYZazQS7YqBOJFZlb8e0wf4IRoD5hpUFTl5EaqrBXHXsmi10hT81Pg==
X-Gm-Gg: AZFdTZcNxpE4uNpzl9UoBn7FODOFfbA4JGuBBV45PCyFyq9Uoya4kushjKUT5RIKeoB
	qpSe4MTw9YJ7/ltp1/r4+IaD+N/hrjZmH5pvfv8uwWpH9MUm1O5skJA5TOodhU1Y/7Tgz3Yrpgt
	bcLS2w0sXhYbPAN/vpapEiqAA2fH0jUvtlc4NVea611AshyKW3gk6mgWw+5YRbX+kBuDSf0PPNR
	Tk2cUOGoTtUFkTSMtLFDYCL28HnKCQFPq+Hn0NEVSCZhhSzs/NKci8RQ7ggXFfgTglWa/4I42d6
	Qnb/D14O+l194+A3ioUPezhFhxbFMhkc0aMJAanng1BYBCj0RDsc/vL2+8hi+oKLHzObHmAf1qY
	EeLJ/UvSWjdCgHjhyo6t3Tk8/3Xd4jwGWLBZqy6M8w6GSqwXWEm9fcyvhgZ0FjIW7MGBDaTA/6n
	VF2Q+phMLDu6+xyWLrjeIrL48WSmcbJVJLoAQWPjQNRIiEKgs50n/hG/JBOxYRZRUakwa4qoh6Z
	LZQAnarGg3xBrSab7Yhf/2NXLTrfswa276HgdfTd/NhM7MYlbztXWwO6PmWAlGO6YYz7n8n5HJ2
	qGtdOtZbitN3/hVogQeAsYnSGdTaWEMY/6+QmdJyx4beK5zf1DreIOczT2R+DrR9D/w95CRhGC4
	jK5JC/Li9PubO4W2PJPqo9e6WKq0u4KbNDL7gjWwzlRhQK5oosKZZiw==
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id 5b1f17b1804b1-4bdcf8c7015mr230597815e9.34.1798227845886;
        Fri, 25 Dec 2026 11:44:05 -0800 (PST)
Return-Path: <vgharaee@gmail.com>
Received: from vahid-mr.fritz.box ([2001:16e0:221:d301:aa5e:52a7:c72e:77c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm21997785f8f.18.2026.12.25.11.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:44:04 -0800 (PST)
From: vgharaee@gmail.com
To: docs@lists.yoctoproject.org
Cc: Vahid Gharaee <vgharaee@gmail.com>
Subject: [PATCH 0/2] Document multi-kernel FIT image support 
Date: Fri, 25 Dec 2026 20:44:51 +0100
Message-ID: <20261225194453.23953-1-vgharaee@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 25 Dec 2026 19:44:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10998
Content-Type: text/plain; charset="utf-8"

From: Vahid Gharaee <vgharaee@gmail.com>

Document the multi-kernel FIT image support recently merged into
OpenEmbedded-Core.

The first patch documents FIT_KERNELS, FIT_CONFIGS, FIT_CONF_DEFAULT
and their associated variable flags in the variable glossary.

The second patch updates the kernel-fit-image class documentation
and provides a practical example using standard and PREEMPT_RT
kernels built in separate multiconfigs.

Vahid Gharaee (2):
  ref-manual: document multi-kernel FIT image variables
  ref-manual: document multi-kernel FIT image usage

 documentation/ref-manual/classes.rst   | 119 ++++++++++++++--
 documentation/ref-manual/variables.rst | 184 +++++++++++++++++++++++++
 2 files changed, 288 insertions(+), 15 deletions(-)

-- 
2.56.1

