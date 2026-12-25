Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32047.1798227848869320655
 for <docs@lists.yoctoproject.org>;
 Fri, 25 Dec 2026 11:44:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Jyn7iRa8;
 spf=pass (domain: gmail.com, ip: 209.85.128.54, mailfrom: vgharaee@gmail.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so24920615e9.3
        for <docs@lists.yoctoproject.org>; Fri, 25 Dec 2026 11:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227847; x=1798832647; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTcMuhfhKWjt5yTSQ4PXfawPI6A/XFwWO5W5AQ7FPqY=;
        b=Jyn7iRa8MOOYSsfk9UEgQW9bWhfZNzeo4N1G8kNNI4ll3o3AUorkM4f/CgGd6ekxaS
         Y5ZtgzUAHUlSW6BkVTSA0mqk9TVbIbT/NihvtTZQVR/skdGSexiz/5JZawSaTkLz2IIn
         hNAwycyhIIR8J8cXm6cmZ/zKTvur78RQhzEQxcSknbZBnOc1A+ibZm2ABObg+GOH4DQ6
         E16mZZoQ9hweJ6RJu7Iqt2u8lMOf6WsvWThCy1KRBjMvhv0ubqyrVBwVWjwZbYU+uNiP
         IzMsXRwYe0cKkdnr40f2W5YtwSBQUO8U8U+B4fiNZ45rLIbfaYXHypzUm4Do17YYqQdB
         jOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227847; x=1798832647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RTcMuhfhKWjt5yTSQ4PXfawPI6A/XFwWO5W5AQ7FPqY=;
        b=Scsjq2QFp475mSJnb24ug/TiyZDAhI0QCZqdvESri53KHD/eu/9y2pIbVr4BxcXSJm
         ROl/+yY2EvG3yP5I0zpvIONVbNLOy3ftwEfrb4pzDdBxMrsvvA3lfkJ5Bpxdcg7LFqjb
         IkQLLMiIhezsq5r7hfSeeBOYc++cT9YStejCDWkwyoJuNnHagWP1AmobSfXHfjejsPlp
         OfNRdt3eh7O9FWUuvtehXprIrhJG/Rb74zEQe4RB16D5ZXf8I7Pmz9LhT3kTAFNN2H/k
         vU88av7Q4A30iSedsLLZEmq2ltB/znNXBAv27CCxV1OhN9OgeZqABWSE1NcZmA75uMGr
         Wz2Q==
X-Gm-Message-State: AB4q+uF/LSqKirfYsA/wOKyu3+90h7Y0kMR5oT2N+SLZM1FKFp58na89
	4PXjwfm/isred4Ucwb6T1ZjwAbU+var52Us0kZ03YpRIRDCnRQYK/6oS7rqhPQ==
X-Gm-Gg: AZFdTZdja4C/uSms4xGj8du7c1nb72EIjSz4hUZC10ZAO5rcAoQlF6zIi016Wzy/znM
	j7edVRf+QhcDc+YfZB2VSdixsK9pVTpSfmiCexQBgeDMb1cZT88aC2M6xhvk4AKLFCy63fDp+Q6
	y7eqNYE3ntyrVIt88o2ikXzkcj/k/uIkpqNPSP1gDXWw97Z4Ei2lpE6AXxV8sYpjf2g4GmbhRNH
	jiODSzrpp/3G3aF4qg+ZPwLS4do6KOfxv9q1urDBmpkrPFrH/TlCBLDJ2odE4OuDZyBiieeZBa6
	GGe4hZjXHudbYUZHR9cIz2arWDVdXqMe8tAy/c2ZgfN0hi/BFpFnHsjHweQYPO3Y3XnZbHiGdDF
	MFbWfrul7qZmWfR0cC2MS0J0XYWuedhlQsjtZ04X3H3KbFizAhy41gQufGgdBaAY4RENeJKZFcr
	Vzi+pSR210LJeTgzSxH3yrXNSKIDdMHz8zznoAQTdWK8Cnmu/t/vwJrM22F6h40U9Nbk/N7owfU
	9Ho2j3qwiLw6SR7LBlY5BRw0nHU8+LrkANz944d6ThYiyZG1LfOLGqzZvtpi3AJ112PxeLtYaDm
	kXkvDyiSqdg72J2W7JxIoRBNrkLDAMKKcyaN5wvyVT/p2CTqFCGKqE506A0rt3GC6nmdF29J7rT
	nRmZ4QqB/H1ZUxDFzcDN5AnLfR7iDpUt9McuPOJs9MymCtLLXoDWbvBRZvflViPMlUjYQIxDxBk
	s=
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr198871265e9.9.1798227847447;
        Fri, 25 Dec 2026 11:44:07 -0800 (PST)
Return-Path: <vgharaee@gmail.com>
Received: from vahid-mr.fritz.box ([2001:16e0:221:d301:aa5e:52a7:c72e:77c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm21997785f8f.18.2026.12.25.11.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:44:07 -0800 (PST)
From: vgharaee@gmail.com
To: docs@lists.yoctoproject.org
Cc: Vahid Gharaee <vgharaee@gmail.com>
Subject: [PATCH 2/2] ref-manual: document multi-kernel FIT image usage
Date: Fri, 25 Dec 2026 20:44:53 +0100
Message-ID: <20261225194453.23953-3-vgharaee@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225194453.23953-1-vgharaee@gmail.com>
References: <20261225194453.23953-1-vgharaee@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 25 Dec 2026 19:44:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/11000
Content-Type: text/plain; charset="utf-8"

From: Vahid Gharaee <vgharaee@gmail.com>

Update the kernel-fit-image class documentation to describe
multiple kernel images and custom configurations.

Add a multiconfig example demonstrating how to include both
standard and PREEMPT_RT kernels in a single FIT image and
select the default boot configuration.

Signed-off-by: Vahid Gharaee <vgharaee@gmail.com>
---
 documentation/ref-manual/classes.rst | 119 +++++++++++++++++++++++----
 1 file changed, 104 insertions(+), 15 deletions(-)

diff --git a/documentation/ref-manual/classes.rst b/documentation/ref-manual/classes.rst
index 7d22277b4..ce301d6bf 100644
--- a/documentation/ref-manual/classes.rst
+++ b/documentation/ref-manual/classes.rst
@@ -1359,14 +1359,13 @@ Its behavior is mainly controlled by the following variables:
 ``kernel-fit-image``
 ====================
 
-The :ref:`ref-classes-kernel-fit-image` class provides support to pack a kernel image,
-device trees, a U-boot script, an :term:`Initramfs` and additional loadables into a
-single FIT image.
-In theory, a FIT image can support any number of kernels, U-boot scripts,
-:term:`Initramfs`, and device trees.
-However, :ref:`ref-classes-kernel-fit-image` currently only supports
-limited usecases: just one kernel image, an optional U-boot script,
-an optional :term:`Initramfs`, and any number of device trees and loadables.
+The :ref:`ref-classes-kernel-fit-image` class provides support to pack one or
+more kernel images, device trees, a U-Boot script, an :term:`Initramfs` and
+additional loadables into a single FIT image.
+
+The class supports one mandatory kernel image, any number of additional
+kernel images, an optional U-Boot script, an optional :term:`Initramfs`,
+and any number of device trees and loadables.
 
 The FIT image is created by a recipe which inherits the
 :ref:`ref-classes-kernel-fit-image` class.
@@ -1436,13 +1435,27 @@ allow configuration:
    when creating the FIT image are specified using the
    :term:`UBOOT_MKIMAGE_DTCOPTS` variable.
 
--  Only a single kernel can be added to the FIT image created by
-   :ref:`ref-classes-kernel-fit-image` and it is a mandatory component of the
-   FIT image.
-   The address where the kernel image is to be loaded by U-Boot is
-   specified by :term:`UBOOT_LOADADDRESS` and the entrypoint by
-   :term:`UBOOT_ENTRYPOINT`. Setting :term:`FIT_ADDRESS_CELLS` to "2"
-   is necessary if such addresses are 64 bit ones.
+-  The kernel provided by ``virtual/kernel`` is a mandatory component of
+   the FIT image and is included as the ``kernel-1`` image node.
+   Additional kernels can be included using :term:`FIT_KERNELS`.
+   These kernels can be provided by other recipes, recipes in other
+   multiconfigs, or prebuilt binaries.
+
+   The address where the primary kernel image is to be loaded by U-Boot
+   is specified by :term:`UBOOT_LOADADDRESS` and the entry point by
+   :term:`UBOOT_ENTRYPOINT`. Additional kernels can override these values
+   using flags on :term:`FIT_KERNEL_LOADADDRESS` and
+   :term:`FIT_KERNEL_ENTRYPOINT`, respectively.
+   Setting :term:`FIT_ADDRESS_CELLS` to "2" is necessary if such
+   addresses are 64-bit ones.
+
+   The automatically generated kernel configurations reference
+   ``kernel-1``. Additional configurations can be defined using
+   :term:`FIT_CONFIGS`, with the kernel and optional device tree
+   selected using flags on :term:`FIT_CONFIG_KERNEL` and
+   :term:`FIT_CONFIG_DTB`, respectively.
+   The default configuration can be selected using
+   :term:`FIT_CONF_DEFAULT`.
 
 -  Multiple device trees can be added to the FIT image created by
    :ref:`ref-classes-kernel-fit-image` and the device tree is optional.
@@ -1500,6 +1513,82 @@ allow configuration:
    the :ref:`ref-classes-kernel-fit-image` class when both :term:`FIT_GENERATE_KEYS` and
    :term:`UBOOT_SIGN_ENABLE` are set to "1".
 
+Building a FIT image with multiple kernels
+-------------------------------------------
+
+A FIT image can contain multiple kernels, allowing the bootloader to
+select a kernel at boot time. For example, a single FIT image can contain
+both a standard Linux kernel and a PREEMPT_RT kernel.
+
+One way to build such an image is to use separate multiconfigs for the
+two kernels. For more information about multiconfig builds, see the
+:term:`BBMULTICONFIG` variable.
+
+In this example, both kernels are built for the ``qemuarm64`` machine.
+Add the following to ``conf/local.conf``::
+
+   BBMULTICONFIG = "kernel-a kernel-b"
+   KERNEL_CLASSES += "kernel-fit-extra-artifacts"
+
+Create ``conf/multiconfig/kernel-a.conf`` with the following content::
+
+   MACHINE = "qemuarm64"
+   TMPDIR = "${TOPDIR}/tmp-kernel-a"
+   PREFERRED_PROVIDER_virtual/kernel = "linux-yocto"
+
+   UBOOT_LOADADDRESS = "0x40400000"
+   UBOOT_ENTRYPOINT = "0x40400000"
+
+   FIT_KERNELS = "kernel-rt"
+   FIT_KERNEL_MULTICONFIG[kernel-rt] = "kernel-b"
+   FIT_KERNEL_DEPLOYDIR[kernel-rt] = "${TOPDIR}/tmp-kernel-b/deploy/images/${MACHINE}"
+
+   FIT_CONFIGS = "rt"
+   FIT_CONFIG_KERNEL[rt] = "kernel-rt"
+   FIT_CONF_DEFAULT = "rt"
+
+Create ``conf/multiconfig/kernel-b.conf`` with the following content::
+
+   MACHINE = "qemuarm64"
+   TMPDIR = "${TOPDIR}/tmp-kernel-b"
+   PREFERRED_PROVIDER_virtual/kernel = "linux-yocto-rt"
+
+Build the FIT image using:
+
+.. code-block:: console
+
+   $ bitbake mc:kernel-a:linux-yocto-fitimage
+
+The build automatically builds and deploys both kernels before assembling
+the FIT image. The resulting FIT image contains two kernel image nodes:
+
+-  ``kernel-1``: the standard Linux kernel.
+-  ``kernel-rt``: the PREEMPT_RT kernel.
+
+For this example, where no device tree is included in the FIT image,
+the resulting configurations are:
+
+-  ``conf-1``: references the standard Linux kernel.
+-  ``conf-rt``: references the PREEMPT_RT kernel.
+
+The ``conf-rt`` configuration is selected by default through
+:term:`FIT_CONF_DEFAULT`.
+
+When booting the FIT image with U-Boot, a specific configuration can
+be selected by appending its name to the FIT image address using
+the ``#`` separator.
+
+.. note::
+
+   When no device tree is included in the FIT image, a suitable device
+   tree must be provided separately at boot time.
+
+   The inclusion of multiple kernels in a FIT image does not
+   automatically install the corresponding kernel modules into the
+   root filesystem. It is the user's responsibility to ensure that
+   the root filesystem and device tree are compatible with the
+   selected kernel.
+
 .. _ref-classes-kernel-fit-extra-artifacts:
 
 ``kernel-fit-extra-artifacts``
-- 
2.56.1

