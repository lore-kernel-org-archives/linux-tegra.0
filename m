Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756830;
	b=SAJQt9Hk5GBqiwdsFvl1UZWvqaTHqWHPAhwHIOVaVmT8W9f73Vb7Q6D7fVfkNXW+7+FE
	 wh9Ba6ae98POs8JAkKp1vDb9fbu7uqRxUX1TB5BeFKu8L98iqi6cEDbvqoSGtxD/K0GRp
	 jTfjIzUy4IYEOxIMOrzmMLkkBwuQfTEMjRMzmlwaTqlds3k3R/HC4FIKPndfUh5/Ui7RO
	 iswTwVEHcbIUQzVijl6sYqMPoCZI8g4rxCpO6TjDN1p49/eJ7s8UknXo5X12U+G3aK25M
	 eYDib99ILdYRjvOZ4HDW1rAAkeQ06iKd8RGJx11Ekx72ezLgu3HSvJWL8PEwmvi+IMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
	b=Vd87Vd2UMeYufbOaDegYZuAS82JhICvYCJS6NCGYHTmBaphzGXJ4sgTJbMLy+ngg4keG
	 7fFGJMakjnr17Em6VTlNZGq/1hO0AK9k6jTk8GLsb5hg9S5qxw4QNyvrBoGUS1FHq99WN
	 T4of6UEOIdomEAc6dl9ZjxnHNhnv6DTaS29wRHM2vCc07Ou4cpyWd1OUxitYJQ9Wf0IYf
	 lO6hOsTZH6pcWQwVuYxYSp+44SBpyzprH1n2XIFZMPUOXMI+2CBljQxB+/qb+npNDozlR
	 fWi76LIOiHQsCEAjjnwiCNV28S7ttl9JGccyRlps6ot476/rPM6mq4IHea6CUnBNIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKUVA+VU;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680A6606A33E
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680A6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKUVA+VU
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5587af3de8so8351666b.2
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756828; x=1797361628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
        b=fKUVA+VUnLMVvjj2MMkpMAXkXNd+7TmZrqRKU/sVOkYBcQ6unLkazNQbAuYtHw/RnW
         Key/gmJfzWbLizr8MbkLNk+AmBPnBjZWegvDKDxDEP36T94iYYdLO0b/qLiRCgoFoNuf
         4k7XsulnHbOeGns5yqT1ZnI9RYF79rjSPT+kO5xVhSSKvY3LNQWMxmw0UIjxWkadsaHt
         9prsy6Pf5z5HBVHEp6gVtPT5pPgsVnlJo4mvxejYSthds9kq7oXa9Bxn3RH9pX0lRS0d
         fUQbSuD6wI4TJOhEf0c6sDOgo4/VuJkNicpHx/YGps7vh87r7oM6/ExBLViwxQ09w1qH
         y98Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756828; x=1797361628;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
        b=EfvtyoBFvoPXM830iqD75km5NJNdVrGYeC12x5rtBpA5Jib2tOnQ/zapirOy5NxwiF
         OTOIIWsQtfdZJJyh3ikAN8V4QHMTkhVaYWo53vD4jWxB+0p9QR7gtEVQeBV9guQ0qFMz
         kEmb+bR6njc0HiGSkYOOPLpuNfDjHFnLS+ZuZSnMjdImLTy8qyVlFUGsHtYEgFsoprgV
         reFHqyjj3icPKWSa5Umo2n3QFv5+109tAweO1efXQyRxQwomTHcADQv8Hysol/7FMnEx
         ST8+3O0iVkh0Ay8k9gKVMdjtrNaB6aEn7Ji36yhkO3aLU+ySdVNziF5T4UudLtHrUn3L
         OxBw==
X-Forwarded-Encrypted: i=1; AL+hErHtkJeV5mMoSZBL557zCk2uRTO8K6B+OvkLKiGHPsuJ5VYGG1G8kst/y+xggQ2NucFR9n/PzpZecJrqQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/udNpL/jUimGGyQtbqqBfksLXHnF47ePZjXwi27tnZQ2gpebi
	/9uJZRcZdwrR6avep/IAjlPYt9gm1F0jj4uf5JF6BYE2Hg3k/FLnxqWSPiOSmg==
X-Gm-Gg: AZFdTZcttbOzLZLxq3yyywl7QUB7j9aZkEK1xFssEoFVO0BeoQCXVCFzi7EUYjHTCSx
	Yihw0w3syKRrgV6CkexdewTXdJ8jTZ87xgOjc4x2ungu5pFqVHOLjf2/8aZ8WuQMHFvrIT9sAd3
	F27bLLxWEEFmb2kFKCvTQlbY2IUIkwOS+QZRYGMhsRbrpPPSgTakmM48VMmzdH3b+Q84v9TAaWx
	focLqR6eus2/2Rcp0x9RnaInbLHAxMIx+PHVD6cY71OoJsEEsLYNHThNxyyOP+NNxmlI1kL1M8l
	VBPPFb6NvmEWr/dpIHKBMlCED2/Rt11XFpC8HslegCjDJZ49fmUPDf3BKly2584cS7/M5un98Bq
	pUHR4WE5m7YvaNG1Aje5RrpaR5MV/gsQMMpcaVAneQ6YjV9d8YbGbDk0QsRYVUVwjAYjc/a0kq9
	qrp3+cNhrULKehLxuHinsz6Hx9LPmV/LVIuO/uuUtHv5sJWS+OtLzg58ubw+g0vpScagevLVzIC
	YwbpYb2Jg4hoFHWdF9lIhU/tsC9ilvBM/YkeH3AK/yll4KCJNkVWvlugZJHg+9U/K4TbFowlbWl
	Z4p8fod76Fiuf6x3GhRMowGcyVcpeu+OwV+vybnwohY048KTCCkf86Qbvgwq+B3PBvxzemna77r
	1o1rOnr/uuwt3DI9Z63Pq/JufM9V+O5Q=
X-Received: by 2002:a17:907:d27:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c559644a38fmr34982366b.10.1796756827626;
        Tue, 08 Dec 2026 11:07:07 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:06 -0800 (PST)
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
Subject: [PATCH v3 00/16] tegra-video: Convert to media-centric pipe
Date: Tue,  8 Dec 2026 21:06:29 +0200
Message-ID: <20261208190645.69219-1-clamor95@gmail.com>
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

Changes in v3:
- tegra_channel_update_gangports() moved after channel_host1x_syncpt_init()
- added a fallback to the first supported format in case if default fails
- fixed returning error and deffering if
  media_entity_remote_source_pad_unique() fails
- added check if tegra_vi_channel is available in CSI and VI
- added v4l2_subdev_init_finalize() and v4l2_subdev_cleanup() to VIP
  since now it has pad ops 
- adjusted commit titles
---

Jonas Schwöbel (1):
  media: tegra-video: vi: Match fourcc against channel format bitmap

Svyatoslav Ryhel (15):
  staging: media: tegra-video: Move driver to media/platform/nvidia
  media: tegra-video: vi: Drop controls consolidation into VI device
  media: tegra-video: vi: Expose all sub-devices in the pipeline
  media: tegra-video: vi: Drop subdevice passthrough ioctls
  media: tegra-video: vi: Build bitmap of formats compatible with
    CSI/VIP instead of source
  media: tegra-video: Expose SoC stepwise frame size limits
  media: tegra-video: vi: Fallback to first supported format in
    try_format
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
 .../platform/nvidia}/tegra-video/csi.c        | 309 +++++++---
 .../platform/nvidia}/tegra-video/csi.h        |   0
 .../platform/nvidia}/tegra-video/tegra20.c    |  10 +
 .../platform/nvidia}/tegra-video/tegra210.c   |  10 +
 .../platform/nvidia}/tegra-video/vi.c         | 562 ++++--------------
 .../platform/nvidia}/tegra-video/vi.h         |   4 +-
 .../platform/nvidia}/tegra-video/video.c      |  74 ++-
 .../platform/nvidia}/tegra-video/video.h      |   0
 .../platform/nvidia}/tegra-video/vip.c        | 106 +++-
 .../platform/nvidia}/tegra-video/vip.h        |   0
 drivers/staging/media/Kconfig                 |   2 -
 drivers/staging/media/Makefile                |   1 -
 drivers/staging/media/tegra-video/TODO        |   5 -
 18 files changed, 529 insertions(+), 560 deletions(-)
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
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (70%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

-- 
2.53.0

