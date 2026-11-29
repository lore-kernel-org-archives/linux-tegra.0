Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961497;
	b=FDU15Gb4ryR4LNKbzS2YvY89/asG/Na9sJJLvXiHEezBrcu2tENkCpO4R9sk8fOdaSVX
	 t6kE1ofsM8ZK189q2TZSCNXAHySuqcATwEdU8cwZURDFgaci44UBvO5LSOWRSfq2UOUY1
	 D2HvIQgYeg5Bu6BbKMaeXvOAMRe2NCQFxWa2H3BCpqRCTIcXzPOVZ2Ksb3CBmklwhY0TF
	 n4c9ZuUG5T50UunL8aQ0TcCSuGILVw/RxjPCkwTBwSVp3x2cNTwUx4lIoZ1cg1ERfkUom
	 nOTdKb8IFHv3oI0eQrfegfQEMzrDMr47T4go/m7jOsB6oLHbSadE8gUC4sn20qpcSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hMQK6hDekOT4eZDPnbMXmd4oC5YLxMnx0UzZ3ZONtCs=;
	b=GC6mqHsAuakY2fHNJIJrG+mw6HuejB/+ojcA7RsUq+u6Iei74gSP5+D0T0Uuw0tJMBLj
	 VDTqcTa3TvRHJPz3nynCfrSKahahxwDAqyQlXv/U3ysWONf0dw0G9FVd/SFDXHPtaEE8x
	 h5sMKwAVtfQncsRhyxuFxs3w88ZV1tK5u9bVCKLOZz6LJGNjc8cg0ULjBVJ9Rcy2NzATk
	 NiDIW/e6ZWC5VeRgUHCvtzDDYpzskA49W1f+/r8gaUEmgyax0bH4GVW7fviBtNIhcupAo
	 r/3q9GFFP3qZioDYkj2JbywUzgvfPZTXc2S8rhynRCoSo9HqbDi94RBwJPcEOqBpRcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQdkhgZO;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B870606A325
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 14:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B870606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQdkhgZO
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so606026a91.1
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 06:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795961496; x=1796566296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMQK6hDekOT4eZDPnbMXmd4oC5YLxMnx0UzZ3ZONtCs=;
        b=vQdkhgZOGd5PhefeblvTE3V6ZgAdJKft1HV8gvvCLwl0YvCsgtj+x0wv+lvT+pu3E+
         4RtfgMZ0SDbjZaCE3CKSX4DVZ/gUzRsg2mEmTgopEtsoNrC5uGWkDpb+O0BcqZVTnLFf
         Q09pS7a6wkCTqbQ8o8ZnQ9EpyJBL4jbab5VU+P2V2vgtlS8unku7NG1HA0EMxIevEbnN
         A+uzLu1Ne1cGajl7jUIE9mS0znMrLYntjiI3mP2yshX/7du2t/619rANI3im7TrESICO
         vycBHkp92f6iulXAYMjZh1WqWADsOT850WMCCqTY1eSVa/J+oXzfKzjzqMi2nw2oGMm9
         oU3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961496; x=1796566296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMQK6hDekOT4eZDPnbMXmd4oC5YLxMnx0UzZ3ZONtCs=;
        b=G/ma7mWJc6qAhbv6lHCFsrTkX/VyGBIY1fdO3R4kRahlaQoltlD5KrQIohYI49iMvN
         6gWRuT5JyQupv8eaYsRxuBOqD9KSgJWjXB5MG2tCpn/TqGHbcHEpeJP/LXkVh0tZ1no3
         U6d2ce7SVn/Pq+dq2Rcf0BiaegCCTVzpePhQfkeXtnNMTuxm59osM5/CiBYdWiNggxjL
         V43l2aQgorbqRmeBFGccgRs0Aw7dBSiTtwjvrvAxWVQKhKnnpHkRZH/o0PoB5klaOLog
         jGbNA+VajcaYYirY1PoY8CZrL+YyWGtoYXlCrk0uqPVEAbSlVfnLB80SGFrbRX96CbeS
         hzkw==
X-Forwarded-Encrypted: i=1; AL+hErHjXmQ4WKipd0fx9oZuimeF+ni/RGzQT+2Zz7jKoBvdXqdUxtgo0C2hSmzDH1UMz1UWbecdXNbxMu9JAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y80GaOXJG/cgx4bjLNHFC1Pz2uvFgNP3S9mbIWvzwUeJTbFTu
	n2M/m0kZB1r5ji27KfTg4Glhw6/3Y06SQw+Ju+FRXaTVni5F+Qf0crWH
X-Gm-Gg: AZFdTZcDRMn5lMcGO5HoEfZXkJZG901sWOeBcd8QAM/h3JVYF659jHH7tRRWGwi6XaU
	QOQv87/8yjE6QTD3MwOEFWAiNQba49Evvj7Cl+Q9tUDMXozXaN1JBxfb6K3bX6YjYOGkuWAJo6h
	DtCkmdlyTsVdS/Iq4o+poYH0YEYSn9gjXz4B/txGDSWiv6SQ9kcHzsqsehDRzHGI56ZKLRNHjwo
	IVbXFxbzxozhXFZyARdAY84cmscitvi/F9qk5hX9hzZ2QuMcgpM4lO1OKTraBH4K40L4Qs5zcUP
	GWN5UhlJbNaJL1PlKe/7x46U7wiHjeHo1wsP7JkhEsVhRLbncF7HyuOxw6A2eXf9OVee8oIvHI7
	mVzJmMBPPUr0A8N0JvvJFLIKaqaFaQkFNOFb9jZOgSrBgc2lBDxKPWBil/O18PtPtb5Sz2fA/hh
	r//o4Y0TlmvtO35HVWnXzsIXv2woFunaom4Ojp95aGOwnVScSQaUtLaXuz17wuBRVnavJMzjmFS
	YumOPEQKk7cNXbfxJY9P9u/ni+6sFOzA5/mJK6rdMh+2Xi0E9ef/I7eTqq5UaAWAhuH0WFB86Fo
	HANNsRM3G9WRvBffr2fZK2vN9Vvr
X-Received: by 2002:a17:90b:4d11:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b4d00bd2cemr20308476a91.51.1795961496535;
        Sun, 29 Nov 2026 06:11:36 -0800 (PST)
Received: from AERO17 ([64.118.149.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm50536755a91.4.2026.11.29.06.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:11:35 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Zhang Rui <rui.zhang@intel.com>,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH] thermal: tegra-bpmp: add hwmon sysfs support
Date: Sun, 29 Nov 2026 22:11:29 +0800
Message-ID: <20261129141129.365139-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The tegra-bpmp-thermal driver registers thermal zones using the
devm_thermal_of_zone_register() helper. However, the core of-thermal
framework sets tzp->no_hwmon = true, which prevents the automatic creation
of hwmon sysfs attributes for device tree defined thermal zones.

As a result, standard user-space hardware monitoring tools (such as
lm-sensors) are unable to detect or display the BPMP thermal zones
(e.g., CPU, GPU, AUX, PLL, and AO temperatures on Tegra186 / Jetson TX2).

Add a call to devm_thermal_add_hwmon_sysfs() for each successfully
registered thermal zone device, matching the pattern used by other thermal
sensor drivers (e.g., tegra30-tsensor.c).

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/thermal/tegra/tegra-bpmp-thermal.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/thermal/tegra/tegra-bpmp-thermal.c b/drivers/thermal/tegra/tegra-bpmp-thermal.c
index 5ac1f63e16..c4051329e8 100644
--- a/drivers/thermal/tegra/tegra-bpmp-thermal.c
+++ b/drivers/thermal/tegra/tegra-bpmp-thermal.c
@@ -16,6 +16,8 @@
 #include <soc/tegra/bpmp.h>
 #include <soc/tegra/bpmp-abi.h>
 
+#include "../thermal_hwmon.h"
+
 struct tegra_bpmp_thermal_zone {
 	struct tegra_bpmp_thermal *tegra;
 	struct thermal_zone_device *tzd;
@@ -281,6 +283,7 @@ static int tegra_bpmp_thermal_probe(struct platform_device *pdev)
 		}
 
 		zone->tzd = tzd;
+		devm_thermal_add_hwmon_sysfs(&pdev->dev, tzd);
 		INIT_WORK(&zone->tz_device_update_work,
 			  tz_device_update_work_fn);
 
-- 
2.56.1

