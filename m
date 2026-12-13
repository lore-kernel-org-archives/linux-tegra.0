Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190298;
	b=gHY7VuqOw1MVfCpSEq6Vv/QEq3QYRm40L96dkidts4m83YEHw+SBtRJqIpTbqdlU4tKF
	 I+uOL1tWSbk/Shg3gb1yEej/UHiBzOkQ1BJcGTX91HFr9my6q+7woyjFzfrSkDWCkQRuD
	 Cdnodc2N32rJzMgcc7j5azgWxgZb9Kme+jqCpriGWVhnxtjCnMWYzBn3CdKuSPDoPbmWk
	 mtEkcKta0d1pshm+vjG6NBZc+ZUfYs3Wd2XEdepUDwfNL0XQXAu5azH1IHDXdOpamhZ1r
	 ePjiY2bplc/Inq2ON8bePoUIj7uJ7SuUoZSgu+/VUoV/5amOk+0RC0BMpZvHhoNVFsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
	b=QxF3yrZgaXvtD0T6okcfdQ6s7LcFVfvE2jlZ7KSQJcNM/HQVoaEg6TocowYtAvlyddlk
	 CQRWE7fTjpCqN+hGAqG1u23UwhOVA8b6UR7/GEmt2pn8K9a6fNMZlMuKaQ3YkNtkNgjhD
	 kmbF5sTOBA4NMbakapJO7Fan49tBf+625eXBM+l13O+R3b3xRAosZRjOxodtWA46s2QFR
	 4Nsj94IjJWDgNnQY9iawpdZYOEy2ZRNbTd2gUtK/IqHJWeW97mKEbGInGWpvwOAuzUZDg
	 5H81bvaED9GNpdT5IMh1w+1Bjfux4+NlbqN6wtudYrX9s/bjzCjc7SdnJX37srSysNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ1+Dwlf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6669606A329
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6669606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ1+Dwlf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so31218775e9.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190296; x=1797795096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=tJ1+Dwlf2J3BnVTfru/jOszTiApwRCWTVeDAXM6/6+Oh/kLv0nwM4XrPuBQIB3YU+M
         NOej+G+HDmwif3EEMdzdveXbODMrSeU3Hw+l71L2Yk6Rs2B4aLmljm7DzDrZhQDmd2Pq
         WoG2yDj7nGUDM3S6TlGfmbE+QBS1Zzk4vAhuh+xh1QCzGMq9yXepoABOFS1bWAS5Q90R
         /GluXcAiP4zRvua94L/LP0b006K6R++WY5lWv5RGxm0kkpnrX62cBP0qdY8wpvfuDrSf
         Ih0Jb0mXEb7ASraXNgdFLUK7h8gVgFFCGVDPMpd0QIDnPAX5fTQQkf/7VSE45CCEtoKw
         Cvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190296; x=1797795096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=CKUOt0pNIGs215ltXapfEkdf3X49OCxqs1/qeKlzMAzW4/cADBj9+O6CGQgbxl7bDI
         7xtVrD/JG+apyzE+YIOFfQ6qUdZOrOOVZidrIT3VQf6Bk0/gIu4lRfzYSCvYzaw1EFKd
         h/Or1GXStr26MUSRLFrjfSKf5nKgwD8xznXB3NwOd6EtZULeYcH0yNltBIY5QobYb0S8
         p3fmkGqI7zTcbOGyvjr8Rn4WFsany8Wpd/rLclqMjLS5SXqwYhF6drzwNya+Jfn+e7sp
         IkBJuNKWa2NcaP8Y4TNMriKZQ67T26nxHb8q7uYrVIx1bJHpyasCj5v4AavgUofE3jcg
         kF0Q==
X-Forwarded-Encrypted: i=1; AL+hErHtA1vfn126zJIM7lXj9mthgV62JaWNtWcH93cBQehPH3I6HyFGqahIdW0rtONjjJ9yxWvRIx81k0WR8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8fSMdPnV0SrC2Cz9YL2J86bu1PQqU795d72Ag2nABPA24nYcXh
	oULLIDv+5REk2qKsd4RbbSfSML9ead3cZVqbbXyIn/HMb8EM0rEOl000
X-Gm-Gg: AZFdTZdU6ySnxQ3yPiAzJCPYrLMtmAgqn8JvF8pStCeVlm7uNcMb9ET25ZtyjkfIEWn
	yNhHZq4xnDITTLYw8gtRr4aSdcmxAELpcVP1JXcTd9bmsAmFB1S90JQG5QfvB4bV33zc81c8YTr
	aZHhSqnBhMIfWUy50fOFXJw7DDFToOGTfrVBBWT77FDZVM+b+DHXSSX8UReHCNMZl4mT3PUx4Do
	YlChCkqxWTLgo7aVDbQP8gKJVe9U8q9ihy3IvK5xEJ+zwWMaeiMmuy9MjPFs+wVWy0KbAuMSZRq
	bi278e54jStdmgtLZy96OAWMf9duKse8BJGO5L97BRruF7f5bf6BShfqT5Sk4TDo89xDldeLhJr
	j2VXnH+JrBshpTr83xax1AmgP+LmviIKC2fkeJ+r4s/q7+vazhH+UOereca0AsUm3QV7GOaIbIa
	e/ujgBDOHOY2xJjx54WAF0g7S1W7bSOjnIzylSdqx790lx4++r2oy5K0dj50Kc8Z0kZpodEjko/
	4sD+nLYKwdwKHPp49NkQA3D+Rxxud7HyHdVE7uHR0Bz8N7Are1mWn2dlCea9ypBpg1qnq4fyRnx
	6m7jERMbzlKehGCn5ze3inPiAlN+K6N1yeUO2wkl66y+2oIM6LrBEfz/RKdUvztKeIdINbV/qFo
	qzcPz
X-Received: by 2002:a05:600c:e554:b0:4bd:8348:62c0 with SMTP id 5b1f17b1804b1-4bd83486547mr5490425e9.25.1797190296119;
        Sun, 13 Dec 2026 11:31:36 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:35 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 3/4] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Sun, 13 Dec 2026 21:31:26 +0200
Message-ID: <20261213193127.2934478-4-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213193127.2934478-1-eli.gavril@gmail.com>
References: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

The GTE timestamps edges in system counter time only, not in
CLOCK_REALTIME.

For lines that request HTE_TS_REALTIME, take a CLOCK_REALTIME snapshot
in the GTE interrupt and subtract the time since the edge to fill in
realtime_ns.

This needs the arch_sys_counter clocksource, which reads the same
counter as the GTE. Without it the request fails with -EOPNOTSUPP, and
an open request gets realtime_ns 0 while another clocksource is in use.
Only the GPIO GTE supports the flag.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 Documentation/driver-api/hte/tegra-hte.rst |  7 ++++++
 drivers/hte/hte-tegra194.c                 | 28 ++++++++++++++++++++--
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/hte/tegra-hte.rst b/Documentation/driver-api/hte/tegra-hte.rst
index 85e654772782..9b9afb1fd9f2 100644
--- a/Documentation/driver-api/hte/tegra-hte.rst
+++ b/Documentation/driver-api/hte/tegra-hte.rst
@@ -31,6 +31,13 @@ For userspace consumers, GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE flag must be
 specified during IOCTL calls. Refer to ``tools/gpio/gpio-event-mon.c``, which
 returns the timestamp in nanoseconds.
 
+A consumer can also request HTE_TS_REALTIME to get each timestamp converted
+to CLOCK_REALTIME in hte_ts_data.realtime_ns. The conversion requires the
+current kernel clocksource to be arch_sys_counter, because it counts the same
+TSC that the GTE uses for its timestamps. If another clocksource is in use,
+the request fails with -EOPNOTSUPP. If the clocksource changes after the
+request, realtime_ns is 0.
+
 LIC (Legacy Interrupt Controller) IRQ GTE
 -----------------------------------------
 
diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index a2d17590400f..8a6b917fb7e1 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/hte.h>
+#include <linux/timekeeping.h>
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
@@ -653,6 +654,13 @@ static int tegra_hte_disable(struct hte_chip *chip, u32 line_id)
 	return tegra_hte_en_dis_common(chip, line_id, false);
 }
 
+/* Usable only while the clocksource is the counter the GTE timestamps with. */
+static bool tegra_hte_snapshot(struct system_time_snapshot *snap)
+{
+	ktime_get_snapshot_id(CLOCK_REALTIME, snap);
+	return snap->valid && snap->cs_id == CSID_ARM_ARCH_COUNTER;
+}
+
 static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 			     u32 line_id)
 {
@@ -667,11 +675,17 @@ static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 	attr = &desc->attr;
 
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
+		struct system_time_snapshot snap;
+
 		if (!attr->line_data)
 			return -EINVAL;
 
+		if ((attr->flags & HTE_TS_REALTIME) && !tegra_hte_snapshot(&snap))
+			return -EOPNOTSUPP;
+
+		/* the GPIO driver takes only edge flags */
 		ret = gpiod_enable_hw_timestamp_ns(attr->line_data,
-						   attr->flags);
+						   attr->flags & HTE_EDGE_FLAGS);
 		if (ret)
 			return ret;
 
@@ -705,7 +719,8 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
 		/* capture has stopped: forget the line even if this fails */
 		gpiod_disable_hw_timestamp_ns(attr->line_data,
-					      gs->line_data[line_id].flags);
+					      gs->line_data[line_id].flags &
+					      HTE_EDGE_FLAGS);
 		gs->line_data[line_id].data = NULL;
 		gs->line_data[line_id].flags = 0;
 	}
@@ -745,6 +760,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -771,6 +787,12 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 				continue;
 			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
+			el.realtime_ns = 0;
+			if (gs->line_data &&
+			    (gs->line_data[line_id].flags & HTE_TS_REALTIME) &&
+			    tegra_hte_snapshot(&snap))
+				el.realtime_ns = ktime_to_ns(snap.systime) -
+					((snap.cycles << tsc_ns_shift) - el.tsc);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 		}
 		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);
@@ -899,6 +921,8 @@ static int tegra_hte_probe(struct platform_device *pdev)
 		if (!hte_dev->line_data)
 			return -ENOMEM;
 
+		gc->supported_flags = HTE_TS_REALTIME;
+
 		gc->match_from_linedata = tegra_hte_match_from_linedata;
 
 		if (of_device_is_compatible(dev->of_node,
-- 
2.43.0

