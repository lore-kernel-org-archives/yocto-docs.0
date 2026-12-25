Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32046.1798227848304118403
 for <docs@lists.yoctoproject.org>;
 Fri, 25 Dec 2026 11:44:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wiwXIDEs;
 spf=pass (domain: gmail.com, ip: 209.85.128.51, mailfrom: vgharaee@gmail.com)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so34228645e9.1
        for <docs@lists.yoctoproject.org>; Fri, 25 Dec 2026 11:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227847; x=1798832647; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4K9srfwC9+Yb7Q+IFLhhpYPIm7nFY1jECRPT44rVEJw=;
        b=wiwXIDEskEqQ+Zymq956npcwQiRaDKRaEcuqhKyofohqhFk4cNTD9v7bqdRv5G4vc2
         +B02VOqQnPCUj4GljxYb9qQZRr/1CluZ+zCv/hFVTHj1llQvT6PPkowz4+gP1tIbfKXt
         uq3HCbprFfmL6LbcN8qDKbdk4G/vhbHQUtdPx7/nJ6I7Eb/zRIT1iCuesTJSEfVjf3kD
         yj/bo6tx256h2tmP8NsOkWinOUduXvg8YctFL4YWtPGuBUxZNaEQp8TTRdJIYUwU/UNE
         1Hs4LYaJL0NptzVsBMRTISZYQOlypg0xZV7zoBY8FzQt6rOyeLM5jyufUArWdTlSkIBe
         uhxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227847; x=1798832647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4K9srfwC9+Yb7Q+IFLhhpYPIm7nFY1jECRPT44rVEJw=;
        b=lJAph+1Cugg1ZW2ux1BeE/30u3YgmrAzB1hxwh0m+0fL6AqGd916y0iPdQHeywDKkk
         OSGHBxT9NVXbmd7WyfoxxgJSIfKP1CVDR6dYuGx1cj6E2iXjdoIhjQdIbMel+xZYiLK3
         RwLvDwPdK3+5ace/yHMWFjIn17tghnfMhYh3HZEI6jPoYj5vtn+wTL9TJBHtVCpkDk+5
         Ac67BTibHyuP2hplFSlquZ1voOZwmySshRWh2Emsaz1N2wFWsE0xyNjWyfX52t8kRxCe
         MC9kUpkSf7LaWHe57o6FhQQ0vZ8n5N4RScgkMuBcfhz9SnAAeLlGH9+LsSn6LO+MqULi
         ZmQA==
X-Gm-Message-State: AB4q+uF9f/tGgLvtfwo9ojeIA5ZZCDIojerZJlmtu/WPbYC80kVnIx11
	Sy3AoarGshs+JuW6bMNIe2iGwufSppBu+jiBjRj+7tytY8jPkVz1tyaN6SyQKg==
X-Gm-Gg: AZFdTZdIqlbW/nPUyiZcQA0YB4PuIh+UI+c0x7u9/zas2+J7Kde8ObpthtKCIexXhlt
	YtXfpfFJZUspc7INKqKtqHiQ/+BMoVPRGLlwmt73a1MZeQ3dj6oAch3i8TDghBHWUDDCdhUsAer
	WY2bnkW/nU7aP070Tr3mEfIrUN7UMHchxxPcz6/21o+0b7CYTlZkCQdfkBjasSUzCGKpmYLGrRl
	0HZTMiWw/ZIL/3Da7Xec0WuUit8p+UXHn1dctFPzK+ZNFrFlCQDF/WkLALOXLeoynUE8YzkGi4q
	McsSdiJ/TvZjbiX5ycwqu4nEwjD6VGJETr/vlLNvnKpEAWY/klYZn/+9Qm9QMuBW4E0PCxoF8u5
	12S7q4naU7OJp/vHz9XnzlHYCZA0xdNsFB0qE/K5kXNrXs89PpCbmR2sn5dGYpi9NMRy9Oxxv/2
	QQJ/2UWoyMXw9nylTklOq6hGdiXZtkaPaNWn4e71vZ0ONRaV6GKZ9NWScXiwfXdXgry+jLmTChV
	DPCsaBfgJfR2fM4AsjgXKbCgEOmyNsmmkoRLe4WPtNXfVaw4dulXYTPNvLB+FzStFasCYkLwDez
	cc3Jn7g34nMZEdpwbjCxwHluXoz+s+zU4oyAIlsUdAmxwh1mObOHunly324iZ1qupQ9XrW5j7Uw
	esITJLVqSYUjn3+02+58GdwsUh7vVDT8lLiKxJWqCfVYYaEsV8NFmTg==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr227482355e9.31.1798227846671;
        Fri, 25 Dec 2026 11:44:06 -0800 (PST)
Return-Path: <vgharaee@gmail.com>
Received: from vahid-mr.fritz.box ([2001:16e0:221:d301:aa5e:52a7:c72e:77c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm21997785f8f.18.2026.12.25.11.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:44:06 -0800 (PST)
From: vgharaee@gmail.com
To: docs@lists.yoctoproject.org
Cc: Vahid Gharaee <vgharaee@gmail.com>
Subject: [PATCH 1/2] ref-manual: document multi-kernel FIT image variables
Date: Fri, 25 Dec 2026 20:44:52 +0100
Message-ID: <20261225194453.23953-2-vgharaee@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225194453.23953-1-vgharaee@gmail.com>
References: <20261225194453.23953-1-vgharaee@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 25 Dec 2026 19:44:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10999
Content-Type: text/plain; charset="utf-8"

From: Vahid Gharaee <vgharaee@gmail.com>

Document FIT_KERNELS, FIT_CONFIGS, FIT_CONF_DEFAULT and their
associated variable flags, including default values, kernel sources
and configuration selection.

Signed-off-by: Vahid Gharaee <vgharaee@gmail.com>
---
 documentation/ref-manual/variables.rst | 184 +++++++++++++++++++++++++
 1 file changed, 184 insertions(+)

diff --git a/documentation/ref-manual/variables.rst b/documentation/ref-manual/variables.rst
index 2be3487b2..6faa89a5e 100644
--- a/documentation/ref-manual/variables.rst
+++ b/documentation/ref-manual/variables.rst
@@ -3320,11 +3320,21 @@ system and gives an overview of their function and contents.
 
       See `more details about #address-cells <https://elinux.org/Device_Tree_Usage#How_Addressing_Works>`__.
 
+   :term:`FIT_CONF_DEFAULT`
+      Specifies the default FIT configuration by name, without the prefix
+      defined by :term:`FIT_CONF_PREFIX`. For example, with the default prefix,
+      setting this variable to "rt" selects the ``conf-rt`` configuration.
+
+      The specified configuration must exist in the FIT image. This variable
+      takes precedence over :term:`FIT_CONF_DEFAULT_DTB` and is empty by default.
+
    :term:`FIT_CONF_DEFAULT_DTB`
       Specifies the default device tree binary (dtb) file for a FIT image
       when multiple ones are provided.
 
       This variable is used in the :ref:`ref-classes-kernel-fit-image` class.
+      This variable is overridden by :term:`FIT_CONF_DEFAULT` when the
+      latter is set.
 
    :term:`FIT_CONF_MAPPINGS`
       When inheriting the :ref:`ref-classes-kernel-fit-image`, the
@@ -3371,6 +3381,55 @@ system and gives an overview of their function and contents.
       When using the :ref:`ref-classes-kernel-fit-image`, this is the prefix
       used for creating FIT configuration nodes. Its default value is "conf-".
 
+   :term:`FIT_CONFIG_DTB`
+      Specifies the device tree for a configuration defined in
+      :term:`FIT_CONFIGS`. The value is a DTB name as listed in
+      :term:`KERNEL_DEVICETREE` or a filename in
+      :term:`EXTERNAL_KERNEL_DEVICETREE`. If not specified, the configuration
+      does not reference a device tree.
+
+      A device tree overlay cannot be combined with an explicit kernel
+      selection using :term:`FIT_CONFIG_KERNEL`.
+
+      This variable is used through variable flags only. For example::
+
+         FIT_CONFIG_DTB[rt] = "am335x-boneblack.dtb"
+
+   :term:`FIT_CONFIG_KERNEL`
+      Specifies the kernel image node referenced by a configuration defined in
+      :term:`FIT_CONFIGS`. The value must be ``kernel-1`` or an entry in
+      :term:`FIT_KERNELS`. If not specified, ``kernel-1`` is used for kernel
+      configurations.
+
+      This variable is used through variable flags only. For example::
+
+         FIT_CONFIG_KERNEL[rt] = "kernel-rt"
+
+   :term:`FIT_CONFIGS`
+      Space-separated list of additional configuration names to include in a FIT
+      image. Each name is prepended with :term:`FIT_CONF_PREFIX` to form the
+      configuration node name. These names must not collide with existing
+      configuration nodes.
+
+      The additional configurations do not replace the automatically generated
+      configurations. The kernel and optional device tree are selected using
+      flags on :term:`FIT_CONFIG_KERNEL` and :term:`FIT_CONFIG_DTB`, respectively.
+
+      For example, to add a configuration for an additional kernel defined in
+      :term:`FIT_KERNELS` and select it as the default configuration::
+
+         FIT_CONFIGS = "rt"
+         FIT_CONFIG_KERNEL[rt] = "kernel-rt"
+         FIT_CONFIG_DTB[rt] = "am335x-boneblack.dtb"
+         FIT_CONF_DEFAULT = "rt"
+
+      Additional kernel configurations reference the same initramfs, U-Boot
+      script, setup image and loadables as the automatically generated
+      kernel configurations, if these components are present.
+
+      This variable is used by the :ref:`ref-classes-kernel-fit-image` class
+      and is empty by default.
+
    :term:`FIT_DESC`
       Specifies the description string encoded into a FIT image. The
       default value is set by the :ref:`ref-classes-kernel-fit-image` class as
@@ -3395,6 +3454,89 @@ system and gives an overview of their function and contents.
 
       This variable is used in the :ref:`ref-classes-kernel-uboot` class.
 
+   :term:`FIT_KERNEL_COMPRESSION`
+      Compression type of an additional kernel defined in :term:`FIT_KERNELS`.
+      The value is used for the ``compression`` property of the kernel image
+      node.
+
+      If not specified, for a recipe-built kernel whose filename is
+      ``linux.bin``, the compression type is read from the ``linux_comp`` file
+      in the same directory. For other kernels, the default is "none".
+
+      This variable is used through variable flags only. For example::
+
+         FIT_KERNEL_COMPRESSION[kernel-rt] = "gzip"
+
+      .. note::
+
+         The binary must already use the specified compression format. The
+         :ref:`ref-classes-kernel-fit-image` class does not compress the binary.
+
+   :term:`FIT_KERNEL_DEPLOYDIR`
+      Directory containing the binary for an additional kernel defined in
+      :term:`FIT_KERNELS`. Defaults to :term:`DEPLOY_DIR_IMAGE` and must be
+      explicitly specified when :term:`FIT_KERNEL_MULTICONFIG` is set for the
+      kernel.
+
+      This variable is used through variable flags only. For example::
+
+         FIT_KERNEL_DEPLOYDIR[kernel-rt] = "${DEPLOY_DIR_IMAGE}/kernel-rt"
+
+   :term:`FIT_KERNEL_DESCRIPTION`
+      Description of an additional kernel defined in :term:`FIT_KERNELS`.
+      The value is used for the ``description`` property of the kernel image
+      node and defaults to "Linux kernel".
+
+      This variable is used through variable flags only.
+
+   :term:`FIT_KERNEL_ENTRYPOINT`
+      Entry point of an additional kernel defined in :term:`FIT_KERNELS`.
+      Defaults to :term:`UBOOT_ENTRYPOINT` and is used for the ``entry``
+      property of the kernel image node. If neither value is set, the property
+      is omitted.
+
+      This variable is used through variable flags only.
+
+   :term:`FIT_KERNEL_FILENAME`
+      Filename or relative path of an additional kernel defined in
+      :term:`FIT_KERNELS`, relative to :term:`FIT_KERNEL_DEPLOYDIR`.
+      Defaults to "linux.bin" for recipe-built kernels and must be explicitly
+      specified for prebuilt kernels.
+
+      This variable is used through variable flags only. For example::
+
+         FIT_KERNEL_FILENAME[kernel-recovery] = "recovery.bin"
+
+   :term:`FIT_KERNEL_LOADADDRESS`
+      Load address of an additional kernel defined in :term:`FIT_KERNELS`.
+      Defaults to :term:`UBOOT_LOADADDRESS` and is used for the ``load``
+      property of the kernel image node. If neither value is set, the property
+      is omitted.
+
+      This variable is used through variable flags only.
+
+   :term:`FIT_KERNEL_MULTICONFIG`
+      Name of the multiconfig that builds an additional kernel defined in
+      :term:`FIT_KERNELS`. The FIT image build depends on the ``do_deploy``
+      task of :term:`FIT_KERNEL_RECIPE` in that multiconfig, or of
+      ``virtual/kernel`` if no recipe is specified.
+
+      :term:`FIT_KERNEL_DEPLOYDIR` must also be set for the kernel.
+      This variable is used through variable flags only.
+
+   :term:`FIT_KERNEL_RECIPE`
+      Recipe providing an additional kernel defined in :term:`FIT_KERNELS`.
+      The FIT image build depends on the ``do_deploy`` task of this recipe.
+      If :term:`FIT_KERNEL_MULTICONFIG` is set, the dependency is on the
+      recipe in that multiconfig instead.
+
+      If neither variable flag is set, the kernel is treated as a prebuilt
+      binary and must already be available when the FIT image is assembled.
+
+      This variable is used through variable flags only. For example::
+
+         FIT_KERNEL_RECIPE[kernel-rt] = "linux-yocto-rt"
+
    :term:`FIT_KERNEL_SIGN_ENABLE`
       This variable is used by the :ref:`ref-classes-kernel-fit-image` class
       to enable or disable signing of the FIT image.
@@ -3433,6 +3575,48 @@ system and gives an overview of their function and contents.
       If this variable is overridden, the :term:`FIT_KERNEL_SIGN_ENABLE` and
       :term:`FIT_KERNEL_SIGN_KEYDIR` variables should also be set appropriately.
 
+   :term:`FIT_KERNEL_TYPE`
+      Image type of an additional kernel defined in :term:`FIT_KERNELS`.
+      The value is used for the ``type`` property of the kernel image node
+      and defaults to ``UBOOT_MKIMAGE_KERNEL_TYPE`` (normally "kernel").
+
+      This variable is used through variable flags only.
+
+   :term:`FIT_KERNELS`
+      Space-separated list of additional kernels to include in a FIT image.
+      Each entry is used as an image node name and must be unique among all
+      image nodes. The name ``kernel-1`` is reserved for the kernel provided
+      by ``virtual/kernel``, which is always included.
+
+      Additional kernels can be provided by another recipe, a recipe in another
+      multiconfig, or a prebuilt binary. Their source is specified using
+      :term:`FIT_KERNEL_RECIPE`, :term:`FIT_KERNEL_MULTICONFIG`,
+      :term:`FIT_KERNEL_DEPLOYDIR` and :term:`FIT_KERNEL_FILENAME`.
+
+      The kernel image properties can be configured using
+      :term:`FIT_KERNEL_COMPRESSION`, :term:`FIT_KERNEL_DESCRIPTION`,
+      :term:`FIT_KERNEL_ENTRYPOINT`, :term:`FIT_KERNEL_LOADADDRESS` and
+      :term:`FIT_KERNEL_TYPE`.
+
+      For example, to include a prebuilt recovery kernel::
+
+         FIT_KERNELS = "kernel-recovery"
+         FIT_KERNEL_FILENAME[kernel-recovery] = "recovery.bin"
+
+         FIT_CONFIGS = "recovery"
+         FIT_CONFIG_KERNEL[recovery] = "kernel-recovery"
+
+      Additional kernels are only referenced by configurations explicitly
+      defined using :term:`FIT_CONFIGS`. The automatically generated kernel
+      configurations continue to reference ``kernel-1``.
+
+      All kernel image nodes use the same architecture and operating
+      system properties. The operating system is specified by
+      :term:`FIT_OS`.
+
+      This variable is used by the :ref:`ref-classes-kernel-fit-image` class
+      and is empty by default.
+
    :term:`FIT_KEY_GENRSA_ARGS`
       Arguments to ``openssl genrsa`` for generating a RSA private key for
       signing the FIT image. The default value is set to "-F4" by the
-- 
2.56.1

