Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975664;
	b=G8g2Bh6Gt0JXNwkX5NCQajW7RELhmRsoqlfZ8qJWfKmOY/w2xAEzmCYuLNwEKFjfqWCt
	 AAa/NPSDZog35v0pM88bkzknXO8GivH9Lvk5i/0Y3lE50vDkCGQ4TSiuA4+bLoRvaKIOm
	 Q6ymdiRtCudIb1Zhauv3gIE2tLI0cf8GERIAek+9xpO7UOY8YXbXcvNPUmYWM5/0QNKID
	 HJpShJayo1vO5s3JZvEN7lt8xbsPz+DMJ2w3bHGT1RuGlePhRtFF5D1zWu/kqA3XQDMIF
	 Jx/P+2I1mCxuMFZjl3fd3+6bZneQK52q20P9yvCAUKN//E4nGeJBOLefnXaDE89yoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
	b=Cg2BtO5GLlCSYuoBcAEQ9rjQhhtBYtRwwd6W/dMelMvfS+g02oSxGU7kDYVHJPjOR9xJ
	 O1UikRqAPdFFoYBJ7dhZ+sYILC/5ZKGHGK30O9TiuXW1M7rmP5KVU+FnCwzzL97fj5PMx
	 vivC8xGTJgIS5mrIvxKZj8Y6XCm5wyEYMaWo1SBumIdnD033l7uIfdnpa1GAyf7yTkRjo
	 0NsDMK67FFdV3e2nyI+dbIegmFK0Y7FpgaiM5tW81ysmcKZfAMB3/WENdKa/yzW89WNlg
	 /3AO7SZp8VhsmQTVY+UBcIMKDFgbsNfrS/FqmngpzrBuNtUpF9OYTGOs+K6wPO0jwrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opDmFnjO;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6753606A334
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6753606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opDmFnjO
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d5b2db4bbso1714192866b.0
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975662; x=1796580462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
        b=opDmFnjOS4ycS4c/vBiasIv3BD9vVMqcv0j5LOrg/hJ0w0JmTklE8wY6kMm2Oi2Jl2
         KTcWu8WZkL4ZIIh2VbgQSL4cqpEI3vFntBWvuAV7sstBXf7EvsftM19QT6+z3lvZkyWv
         lpnAbShzgsXMvUIoaK+WzXlzAnXLzNrdZ0yCI52mxvsbSwaFtzGw8auAEP7/o7ve3gWF
         faWEoU3igN+5QG4e3vyYixtQyaQ6Do4xcUqr3XfVqFrjKyPcLmCROHm0r1YBBE2dW877
         bfUQ1ci8gVOgpzSN9yRskDQmSQQ0RoWRH49BVTllgUbVS9h/wRArGVZTxQHSbm4Tug8p
         FR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975662; x=1796580462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
        b=yJ9rIMGoSdoy21x0JUKUo/1bTZ1EoJd3M/oVurMS4m8B5KIChXX0LxSidI1mWYDMF0
         9TI18zC7rx/0Azut7GXN86y/xbMdufP3LeFGov++EJ1xQybfBGOUE1P7U6D1FTm99l4G
         WSWL0Wx6zb15u40NgN3juUNf5cOW5bsKJN3BBetG7a0tCdhK9InHM6OW4Ry3KC53v9Jb
         kGtDv49iWTTh7javcWOPPeKHxu/xL4IlFrrAA9fnUNg82DQYKqY5pclK/mye2rW4upgj
         XP2s9th+F4F3+tM0I2fkI/ZHYYIvpeU2afjtE6+9Vm2lkp6gOc49sSOLpBKHN79ePMtO
         Bi+Q==
X-Forwarded-Encrypted: i=1; AL+hErGfEhoA8ewmBOLrEdJ2f+UGcuUBVAJxCllNL0ljoCSa8yaTv7BLUsxzEugXQTSkreupPlVVq0tPq61vxQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8wm1N7XMAwRiKXGxe++h/jgkgJhcMmStP/7CBUgWe57nV2uxZi
	BLnAhgIJFlD0Iw5l2GrOlqSu6qq3Nz5S4IiOLunLGdfSCLkr4/wVA8ZN
X-Gm-Gg: AZFdTZeMtqvvSXq6y93mpldrq9mM29uLpqXT1JTOfYgDwAfhDlQvOnvbwp2pRj9h2Yu
	u42McWjcbq03eiq2Esfv1i2n/+l1JuqdgmpH31zEW+814FloiZ/qBQzcQFvugdwMt0PuMBOg5t5
	/2tJPzF/sf3nq5UMHH1W438uLBjFpzakuUVfzw+s1LxLtNFRUadxpdc8OOTn0Uq/0+zJb9V4qlG
	w4Inv9VsuNqwlH+OtPr99AG7+/Ijh2fHrHCGspA4V5xkG8W2Oz7RBvS59lzr+6tkIbpcmqGsC+g
	JGjDPn/f5jQTDT4f87K0dco2tJ+TGxWWQMo6VW8/SOLaUmua8TRMohRxXUKTue6KrKTdUcWR2+M
	Wa9S6UiFlnju88vGmawG6l8cOb3vVxWjTJfkUApNg+n8oI6AGyWhXX6kqqiSpyV1+rpAuWAh0uT
	9wL1MoMhx3UapQps83jIIcSwGbRxYLpeQ5MKhwd4tn64IU7qyyl0lqJKWPT/4fldgaFO3UmUV0k
	NOTrWuUuf3E9JFwj4/Gf2CcGGAli3xtz90j5yc5njgyjP6rABpjH9orfCiDXebRXA3Ivcq7WwtI
	l56g+BbJw3S99xq815iFv/jHESRlbVBlwjg/SvhQtpGn3OF+EEt3wyK2F/AZvoam+vdS1GJCAXf
	XXl1TA1b5VXM=
X-Received: by 2002:a17:906:f358:b0:c50:8612:d441 with SMTP id a640c23a62f3a-c513aaad604mr1633174766b.21.1795975662112;
        Sun, 29 Nov 2026 10:07:42 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:41 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 01/15] staging: media: tegra-video: Move driver to media/platform/nvidia
Date: Sun, 29 Nov 2026 20:07:08 +0200
Message-ID: <20261129180722.142186-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Tegra Video Input drivers are mature and developed enough to be moved
from staging into the media subsystem. TODO file removed. Path in
MAINTAINERS updated. No other functional changes are introduced.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 MAINTAINERS                                                  | 2 +-
 drivers/media/platform/nvidia/Kconfig                        | 2 ++
 drivers/media/platform/nvidia/Makefile                       | 1 +
 .../media => media/platform/nvidia}/tegra-video/Kconfig      | 0
 .../media => media/platform/nvidia}/tegra-video/Makefile     | 0
 .../media => media/platform/nvidia}/tegra-video/csi.c        | 0
 .../media => media/platform/nvidia}/tegra-video/csi.h        | 0
 .../media => media/platform/nvidia}/tegra-video/tegra20.c    | 0
 .../media => media/platform/nvidia}/tegra-video/tegra210.c   | 0
 .../media => media/platform/nvidia}/tegra-video/vi.c         | 0
 .../media => media/platform/nvidia}/tegra-video/vi.h         | 0
 .../media => media/platform/nvidia}/tegra-video/video.c      | 0
 .../media => media/platform/nvidia}/tegra-video/video.h      | 0
 .../media => media/platform/nvidia}/tegra-video/vip.c        | 0
 .../media => media/platform/nvidia}/tegra-video/vip.h        | 0
 drivers/staging/media/Kconfig                                | 2 --
 drivers/staging/media/Makefile                               | 1 -
 drivers/staging/media/tegra-video/TODO                       | 5 -----
 18 files changed, 4 insertions(+), 9 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

diff --git a/MAINTAINERS b/MAINTAINERS
index 68811a0b7916b..a79059f2d77fb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27916,7 +27916,7 @@ F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-host1x.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-vi.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-vip.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra210-csi.yaml
-F:	drivers/staging/media/tegra-video/
+F:	drivers/media/platform/nvidia/tegra-video/
 
 TEGRA XUSB PADCTL DRIVER
 M:	JC Kuo <jckuo@nvidia.com>
diff --git a/drivers/media/platform/nvidia/Kconfig b/drivers/media/platform/nvidia/Kconfig
index b211b46877f63..53f34308f5aff 100644
--- a/drivers/media/platform/nvidia/Kconfig
+++ b/drivers/media/platform/nvidia/Kconfig
@@ -3,3 +3,5 @@
 comment "NVidia media platform drivers"
 
 source "drivers/media/platform/nvidia/tegra-vde/Kconfig"
+
+source "drivers/media/platform/nvidia/tegra-video/Kconfig"
diff --git a/drivers/media/platform/nvidia/Makefile b/drivers/media/platform/nvidia/Makefile
index 428415ff83de1..97a94b60fee93 100644
--- a/drivers/media/platform/nvidia/Makefile
+++ b/drivers/media/platform/nvidia/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 
 obj-y += tegra-vde/
+obj-y += tegra-video/
diff --git a/drivers/staging/media/tegra-video/Kconfig b/drivers/media/platform/nvidia/tegra-video/Kconfig
similarity index 100%
rename from drivers/staging/media/tegra-video/Kconfig
rename to drivers/media/platform/nvidia/tegra-video/Kconfig
diff --git a/drivers/staging/media/tegra-video/Makefile b/drivers/media/platform/nvidia/tegra-video/Makefile
similarity index 100%
rename from drivers/staging/media/tegra-video/Makefile
rename to drivers/media/platform/nvidia/tegra-video/Makefile
diff --git a/drivers/staging/media/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
similarity index 100%
rename from drivers/staging/media/tegra-video/csi.c
rename to drivers/media/platform/nvidia/tegra-video/csi.c
diff --git a/drivers/staging/media/tegra-video/csi.h b/drivers/media/platform/nvidia/tegra-video/csi.h
similarity index 100%
rename from drivers/staging/media/tegra-video/csi.h
rename to drivers/media/platform/nvidia/tegra-video/csi.h
diff --git a/drivers/staging/media/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
similarity index 100%
rename from drivers/staging/media/tegra-video/tegra20.c
rename to drivers/media/platform/nvidia/tegra-video/tegra20.c
diff --git a/drivers/staging/media/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
similarity index 100%
rename from drivers/staging/media/tegra-video/tegra210.c
rename to drivers/media/platform/nvidia/tegra-video/tegra210.c
diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
similarity index 100%
rename from drivers/staging/media/tegra-video/vi.c
rename to drivers/media/platform/nvidia/tegra-video/vi.c
diff --git a/drivers/staging/media/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
similarity index 100%
rename from drivers/staging/media/tegra-video/vi.h
rename to drivers/media/platform/nvidia/tegra-video/vi.h
diff --git a/drivers/staging/media/tegra-video/video.c b/drivers/media/platform/nvidia/tegra-video/video.c
similarity index 100%
rename from drivers/staging/media/tegra-video/video.c
rename to drivers/media/platform/nvidia/tegra-video/video.c
diff --git a/drivers/staging/media/tegra-video/video.h b/drivers/media/platform/nvidia/tegra-video/video.h
similarity index 100%
rename from drivers/staging/media/tegra-video/video.h
rename to drivers/media/platform/nvidia/tegra-video/video.h
diff --git a/drivers/staging/media/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
similarity index 100%
rename from drivers/staging/media/tegra-video/vip.c
rename to drivers/media/platform/nvidia/tegra-video/vip.c
diff --git a/drivers/staging/media/tegra-video/vip.h b/drivers/media/platform/nvidia/tegra-video/vip.h
similarity index 100%
rename from drivers/staging/media/tegra-video/vip.h
rename to drivers/media/platform/nvidia/tegra-video/vip.h
diff --git a/drivers/staging/media/Kconfig b/drivers/staging/media/Kconfig
index 644aefdb9d41e..8a5f6dcc49adf 100644
--- a/drivers/staging/media/Kconfig
+++ b/drivers/staging/media/Kconfig
@@ -34,8 +34,6 @@ source "drivers/staging/media/meson/vdec/Kconfig"
 
 source "drivers/staging/media/sunxi/Kconfig"
 
-source "drivers/staging/media/tegra-video/Kconfig"
-
 menuconfig STAGING_MEDIA_DEPRECATED
 	bool "Media staging drivers (DEPRECATED)"
 	default n
diff --git a/drivers/staging/media/Makefile b/drivers/staging/media/Makefile
index 584720e91327c..b8d874766371e 100644
--- a/drivers/staging/media/Makefile
+++ b/drivers/staging/media/Makefile
@@ -3,7 +3,6 @@ obj-$(CONFIG_INTEL_ATOMISP)     += atomisp/
 obj-$(CONFIG_VIDEO_IMX_MEDIA)	+= imx/
 obj-$(CONFIG_VIDEO_MESON_VDEC)	+= meson/vdec/
 obj-$(CONFIG_VIDEO_SUNXI)	+= sunxi/
-obj-$(CONFIG_VIDEO_TEGRA)	+= tegra-video/
 obj-$(CONFIG_VIDEO_IPU3_IMGU)	+= ipu3/
 obj-$(CONFIG_VIDEO_INTEL_IPU7)	+= ipu7/
 obj-$(CONFIG_DVB_AV7110)	+= av7110/
diff --git a/drivers/staging/media/tegra-video/TODO b/drivers/staging/media/tegra-video/TODO
deleted file mode 100644
index c821081668942..0000000000000
--- a/drivers/staging/media/tegra-video/TODO
+++ /dev/null
@@ -1,5 +0,0 @@
-TODO list
-* Add support for Ganged mode.
-* Add RAW10 packed video format support to Tegra210 video formats.
-* Add support for suspend and resume.
-* Make sure v4l2-compliance tests pass with all of the above implementations.
-- 
2.53.0

