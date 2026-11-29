Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975662;
	b=IlEzOADs+NGZBlIUyZrbRBApMHdSkiYScsaxnDFAHf2Os4XH9QcFtGbcUg5BWDKWB1ys
	 6kd/iAdKSa5wIlM56wm6S8/HdLk7i90LnbPXfMMd67z0dZwjTZc/zXkyc4i6jXeKSy9yi
	 W8PqjvSE+IJbviqT7qeKlO0VQx7Nn0wEBwFzhKCl+h/R23e5t2788KzMOPRrjfNa+3caR
	 ZV7KMvql1SEc8rOYlpg8EeBOf1cV2D2cRSyZynZvJHa6mDmZHAwW7y56Xthml+kWu1V1C
	 7eILbJRvsh/qsdU6DHagtFnZ7jokUkjW4z1pSDolyIf4vTxzIjGOg2ypI0uDo7wwx+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
	b=A4x0zKj80Y6VuBdRLAYLKnCcnjKhY6hwb43J1xR3JROf5inPA58fd8heEKqMMkXiaMqx
	 lnVJN72vTvyPnOcM32q+QMf+Vm3L0vc+hhjokzZcO6DrfwHxLofnH8rfwPXrVTA2B3KjU
	 xTalCAFxfRuMJEt1ReDbzLl6rOIMZEa/jgZ1pNpmlEWLhblp2/F7b91oB2G16AFAwjWmW
	 7V+lvZRA/CHc3KUOyCUPROS3K3WagkQ/k4Qspji6nvjrTlNGIZ4563KXRh1zOL59dqxIm
	 x+zYZ2JjQ21SaQlWI7Ql+7RdKAWABQuw6enycA00ToEMJqFf8j4AupyjZe056bIr2gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqFP3BHP;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90949606A31C
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90949606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqFP3BHP
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c506a231b88so1277124766b.3
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975661; x=1796580461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
        b=VqFP3BHPIcnuCKAMJJeSJgNGRtcl58zdvJ/3ddGFAD5cPO47OEgCXdle4QBnJPyrty
         s3y1lGlwzU60aj2CgXWyGnP88mYTR1X+tDcwtUIS2I+AggCoYKXRCe3V1mJbBamNzDY2
         zMh+fdiIyYTDIytJwSzOa8Rmp7vuT1vjitzkLPM1aNfpsF/zJJGmLjRNeR4gNuz/nQKV
         gsn5ZIjuGrTmsT5HCEj9D+mq/hzo3UBDrpkDspC50pKcHgxBmPKKLllhdVyOr7g8pmiL
         bOOoSI7MY/cY2zUDmIRfH93tvfV6Jp4NR1CrYPjn5xSAWsya3pAFEgRwzeLFQUkpHhIT
         o9Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975661; x=1796580461;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
        b=IN8Y12v6P4scQueuNj/FF+MAnxglaLIdjUIvXSC5Fa7aNEja6uVxyGuTSrfv8Cv1ZT
         BJn/alpo+ZlFTUMo1qGrg3NLTNMrsEzu84a0VCv6ZCL3go2QloV+UlMop65laKj08fsb
         unlRPiPn9Nst6oA1TH1uqthQekyBg3jBuV6/7EQ/rK3UJaIY7JFcx2dNiYrFBYQWsWHw
         AqviTdCtgIUPsMcsYgsJOJ6X+cabnkxPkgTMI40NEE1ILrcKSyv+iflY/nuuB/vHKxQC
         cPUE82y021myjmkR7bWuqsObGP8dKGRVTnpmjxaYKMgccxxglxXEF7tMhTcdzGEF0sv5
         ZQDQ==
X-Forwarded-Encrypted: i=1; AL+hErFsKtN4dl+b7cmi8ICQnJqvbO/TKry7ESpkGmDMlRIHTVNXIxnq9XMFV+z3jw/yjCDmb8e9IQ3brssk8w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9uWukHZ41MfPyOYZ9Ii5gdc57Tp5W5jgzHoQUnfbDb9OUEZZCC
	fPGENeuxJ8jQIj7ECUi+xDwMABnkvAGb7Jr6SxDFPoixoHYaYGYVOOaL
X-Gm-Gg: AZFdTZefVLy/Cz40QrwvJn58sXE96IBeUHLi/JwtnFPU4wswFGQEV7gaxh7u4rdZVt4
	pdRUHnMfJ9TitxawaEYNeEdCQ59dJlxu/t9ZFqQwnx1pqmMIvDtR5i7U/MAV5y9LmKBuLZljUP2
	8+//JowFMmy6kyrxbM6Cv/55B00PUYwxB1kjqCvJ/5hgYi3EO0KxbyQ8XFTsTJn8JDV5CgmxZqv
	l8kie1a45AJxotDJeP8pzZgAGiSArL2v8FI4iVo1Xo+IyJvLGE68PVOFHi80RYXT1mtBroqkxEs
	7iKyhbU53NAux9lcUI7bbWsozqdm1ki0ckoYqWfEYvbX6FOESI7qzZORf+ByLCgJ8RK+t+9Lhes
	GmWir9C3eHxUUMT/SbUQKAuYkqEnBSsWZco1tZcS35kzFwIj18MohXo3m2dtp9UhafR5EmcraFk
	rjhCLHZfs74EpCUa4BdTB+x2aYVDU43Aa5PyodEW9DNJc/rUyCMUvmMiVsiFTr80bkLsNpVLt+d
	etDfvpINPCv+mUtCUY/3s01EhkN00sxCQM9rY1g8BWN2A7WxD90FJwI6yZLtZZQHBW7xfcbG+cO
	E2i4tIJZegf0EaOZLon1H1MU3re8NrQA+Jq84qVl5QLJxjuHdwuMX27ucGJKlg9MbyZBeSOz5sF
	/5qdbn+HEEA==
X-Received: by 2002:a17:907:6e90:b0:c2d:fade:e089 with SMTP id a640c23a62f3a-c513a1e6bcemr2458268166b.0.1795975660783;
        Sun, 29 Nov 2026 10:07:40 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:40 -0800 (PST)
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
Subject: [PATCH v2 00/15] tegra-video: Convert to media-centric pipe
Date: Sun, 29 Nov 2026 20:07:07 +0200
Message-ID: <20261129180722.142186-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimal set of changes required to convert video-centric pipe into
media-centric. I know that moving to /media should be last commit,
but it may be beneficial to keep this history in the /media subsystem,
instead of leaving it in staging.

All changes were tested on:

LG Optimus Vu (P895) Tegra30 device:
 - MT9M114 front sensor with complex topology and irregular pad mapping
 - IMX111 rear sensor which has simple pixel array and a single pad

ASUS Transformer TF701T Tegra114 device:
 - same MT9M114 front sensor
 - OV5693 rear sensor which has simple pixel array and a single pad

Nvidia Tegra Note 7 (P1988) Tegra114 device:
 - OV5693 rear sensor

They all work and produce images.

---
Changes in v2:

- added VIDEO_V4L2_SUBDEV_API selection
- fixed video device and tpg channels remaining if
  v4l2_device_register_subdev_nodes() fails
- restore vidioc_enum_input(), vidioc_g_input(), vidioc_s_input()
- dropping bitmap entirely was switched to using it to sync
  VI and CSI/VIP bridge formats
- tegra_channel_update_gangports() moved from
  tegra_channel_set_subdev_active_fmt() into tegra_channel_init()
- switch to defining v4l2_frmsize_stepwise as part of VI SoC
  instead of filling it via vi_fmt_align()
- restored and fixed tegra_get_format_by_fourcc() logic, it
  matched only first instance of pixelformat, though it may not be
  supported
- updated tegra_channel_enum_framesizes() to use v4l2_frmsize_stepwise
  from VI SoC
- upgraded __tegra_channel_try_format() to accept and fill
  tegra_video_format struct
- changed to tegra_channel_enum_format() dropped
- updated tegra_channel_link_validate() logic to use active format from
  tegra_vi_channel struct
- in tegra_v4l2_dev_notify() use parsing of media tree to get video
  device instead of blindly v4l2_get_subdev_hostdata() from subdev
- in tegra_channel_get_remote_csi_subdev() added tegra_csi_tpg_ops check
- updated tegra_csi_enum_bus_code() and tegra_vip_enum_bus_code() logic
---

Jonas Schwöbel (1):
  media: tegra-video: vi: Match fourcc against channel format bitmap

Svyatoslav Ryhel (14):
  staging: media: tegra-video: Move driver to media/platform/nvidia
  media: tegra-video: vi: Drop controls consolidation into VI device
  media: tegra-video: vi: Expose all sub-devices in the pipeline
  media: tegra-video: vi: Drop subdevice passthrough and input ioctls
  media: tegra-video: vi: Build bitmap of formats compatible with
    CSI/VIP instead of source
  media: tegra-video: Expose SoC stepwise frame size limits
  media: tegra-video: vi: Report stepwise frame sizes instead of
    querying subdev
  media: tegra-video: vi: Configure capture format locally without
    subdev calls
  media: tegra-video: vi: Implement link_validate for video entity
  media: tegra-video: video: Resolve video device via media graph on
    notifications
  media: tegra-video: Remove remote source subdev helper
  media: tegra-video: csi: Scope pad and state ops to TPG mode
  media: tegra-video: csi: Add pad and media operations for own CSI
    channels
  media: tegra-video: vip: Add pad and media operations for VIP

 MAINTAINERS                                   |   2 +-
 drivers/media/platform/nvidia/Kconfig         |   2 +
 drivers/media/platform/nvidia/Makefile        |   1 +
 .../platform/nvidia}/tegra-video/Kconfig      |   1 +
 .../platform/nvidia}/tegra-video/Makefile     |   0
 .../platform/nvidia}/tegra-video/csi.c        | 299 +++++++---
 .../platform/nvidia}/tegra-video/csi.h        |   0
 .../platform/nvidia}/tegra-video/tegra20.c    |  10 +
 .../platform/nvidia}/tegra-video/tegra210.c   |  10 +
 .../platform/nvidia}/tegra-video/vi.c         | 548 +++---------------
 .../platform/nvidia}/tegra-video/vi.h         |   4 +-
 .../platform/nvidia}/tegra-video/video.c      |  74 ++-
 .../platform/nvidia}/tegra-video/video.h      |   0
 .../platform/nvidia}/tegra-video/vip.c        |  94 ++-
 .../platform/nvidia}/tegra-video/vip.h        |   0
 drivers/staging/media/Kconfig                 |   2 -
 drivers/staging/media/Makefile                |   1 -
 drivers/staging/media/tegra-video/TODO        |   5 -
 18 files changed, 495 insertions(+), 558 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (94%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (75%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (74%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (78%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (72%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

-- 
2.53.0

