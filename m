Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190294;
	b=MdXbOOj4TM8jn26m0Osdj+LE2k5RqzuqxECnf0Pj8opckI7leahx1Dr6kptvDxtC9ch4
	 ELQoPe8R1IcVt/hBNC5kenOxzgS3gFBzR0h2Vl7odzzEF27Q8bi9G+sh9FaScT5AZ+Kdb
	 Rr5/yoH2lolZVlTi+G0LR1MoOb66fNU3BmiO5gHiQri+whFyLgKrtBbObrvSZTR1OMK3Y
	 JL01FTuP59epu+BQIMIwFa3jIWNV6rZrTKce3bWcVAVO0Z2Q9AXxX3MnHN8BrWdzmw2Dt
	 AXHsa75Ir/SFqf8FP2Ps+eAaFaBACE1LE1MjvfDC88L2SNXfQpR0pjXuOLCtQiauDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
	b=VffFnCqPRgIic2LaI5mWbbkdC5Ut4XpVTPOaGSGV5gehDI4oqAXdA4bceCYANWw4PNQu
	 n6vvKtLmv+iU39oTJJWKP6fQfZdKMiAZCvGOb4dLoXk47KKyn126ewZ5P8c3+Q9WYROoN
	 rTzkG2jbthFwsvV8rpmXwSsUseNB1+tJkOX3eRDyrYGKcK/p7qu1FBCMVI/qkeRKELVm1
	 klPLhTmIZDTt+IUvMNsMoTFzDZmFfAgE+pPBnqpor+bt7DwHXJyF7kv60o+MTw0LuhIgB
	 cMgRmq0I5N17VfZvkc0HKidxYcVWlk3djOAYXcWVoSFvI6G837Xnp4ZXDOOLZ35U8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpSjTJWD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B0C606A33A
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B0C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpSjTJWD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so1552455e9.0
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190292; x=1797795092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
        b=GpSjTJWDYW1XLKX534dphibWvkZE5A8aZOqQImvppbc1Ud9hKTYZtQ7nhVqlQp8IgA
         NpWDLStzDzcodBnM9bjKxw+QS1rKkqPNHKI/Aw06mLhVOX5oxEFTusvxO122MLo0FTEW
         fWwo3D/3b19xj90zcvytGmyFHFRj9Ao+xf+g64soJC/IYK1f67bhR2rV5Tijeg8cRhAm
         i7h9EjXYs0rg/otb9N3OWV3GB2EkoygFpvPLr+dnGPjrHvHU+iHSJHsNwHugU6w04PBk
         JFJOH18ruZiFIhaM5ewkh9HLPPN5zcxKaMN57u8Ef1Fj9QhzDj7cJWQmm0uCh31IGPqB
         kMOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190292; x=1797795092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
        b=wt5h8e9nN9tyZViTzqeG3lLMJwO+BF2dwMgVM9mff5rUvSce35cLc/8wa5nA42DsE+
         n7KLA/Mc84erhu6QQyOgwWXyMlb911imwESFIwGSoeL4PLYTo4Z6rKaO1cGsHYnX5HTA
         Ug5Zk/Bttj3ZbhAbhNn9ToVw3D9x2LQ9KwTfuNJJzghnE6Xusyz9QaHhYYhnmnbIUXrP
         cgnX+1I0Y4doLLrv1JcmeXgdltJItM/wWXh81UTDcLAZnu/DbGHUv/N+p9/0dmYIVbpM
         SStrSHwMT2E0vuZG4fxN12Z14XjaruHi+8cqncw9jEL+D1D14VgqlvqjTUckQI9dzuVi
         usSw==
X-Forwarded-Encrypted: i=1; AL+hErEvDdc7NeJpBT7dQAhN+qo3hIJdlYXlJ7uVqtLh9sC9IJz51QefxGt/Ccpxe1b3p8W9+L/AB/qzqgPpFA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OZ4U4WMn92oyI35Z5ntJ2kdoo+Y8CmEnTX1jTe6GtIhRfiadb
	IXkHfh2A9o2LbULEbYyvDzyarh20JmCTJ49VrGidFspQxuVXFwjJYk0g
X-Gm-Gg: AZFdTZcgy+awry/MjheddL1v4PVIAoD2plgkyWV9JE7ZuJh2rLss50Jbb2a6JI/eS/l
	NZphU0AaheTbmwpJRNYVqAOr1/bxo4+upq/qQwMCXZ2WN0oXVeaTGGgFduzkEKe3/QI7O/E4VMI
	nCApxu7aT7vPTYfFy4VrXaxc+1Dl4w5uPuds3No3x21wRPKxX5PuIA48Gm13S5UIt5Ny7QQ4FST
	paxXM0FfeGLSSZHYrNCsCPjSpusMi9QBtz5PjP2KyABdcCOMeAW632K3VAInOfg/ysG6+aPwbiu
	Uk6s1eUt2Sat/0+ygT3/qRi9fep0kPu244lS1JUwr2VgfOPIsx72E5ypbxdreJ4n8K0zSk3VSng
	05pzvIPvEz2y7TtJiIuqpeYU27aTROFJVKuC4A66xsz9+nOgFfA2BQq64ntecoP4eKa/zyXgi/e
	EQZkTBT0lYHrcXTNqb/Gc77rkRnW9+bz3tJsaMBwfVLH5shoimDuu9YMb+TpnXz6lhYix/AwHMR
	VdjcS9NUTiYnw7Zcb31+yepjEgV6HkWXq1UAXIHiR2VE6A3KDTyKLoALpI/YfySffvPSzhM41h0
	9ZNBCI/Oo/876q+g2T3qm9L1CEetw2cGQuAN16ji2aeAioU1S3ZGjfxDlHwCfBj320qNlIBetE1
	0+hp5Mw==
X-Received: by 2002:a05:600c:1396:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bc34d5ff0dmr92075665e9.31.1797190292356;
        Sun, 13 Dec 2026 11:31:32 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:31 -0800 (PST)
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
Subject: [PATCH v2 1/4] hte: rename edge_flags to flags
Date: Sun, 13 Dec 2026 21:31:24 +0200
Message-ID: <20261213193127.2934478-2-eli.gavril@gmail.com>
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

The line attribute flags hold only edge flags today. Rename them, and
enum hte_edge, so that flags which are not about edges can be added.

No functional change.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c |  4 ++--
 drivers/hte/hte.c          |  6 +++---
 include/linux/hte.h        | 12 ++++++------
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index 8d5a803075f9..a2d17590400f 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -671,12 +671,12 @@ static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 			return -EINVAL;
 
 		ret = gpiod_enable_hw_timestamp_ns(attr->line_data,
-						   attr->edge_flags);
+						   attr->flags);
 		if (ret)
 			return ret;
 
 		gs->line_data[line_id].data = attr->line_data;
-		gs->line_data[line_id].flags = attr->edge_flags;
+		gs->line_data[line_id].flags = attr->flags;
 	}
 
 	return tegra_hte_en_dis_common(chip, line_id, true);
diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index 91ad2492d8c8..0a11feaa7b8d 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -726,7 +726,7 @@ EXPORT_SYMBOL_GPL(devm_hte_request_ts_ns);
  *
  * @desc: Pre-allocated timestamp descriptor.
  * @line_id: line id.
- * @edge_flags: edge flags related to line_id.
+ * @flags: line flags related to line_id, &enum hte_flag.
  * @name: name of the line.
  * @data: line data related to line_id.
  *
@@ -734,14 +734,14 @@ EXPORT_SYMBOL_GPL(devm_hte_request_ts_ns);
  * Returns: 0 on success or negative error code for the failure.
  */
 int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-		       unsigned long edge_flags, const char *name, void *data)
+		       unsigned long flags, const char *name, void *data)
 {
 	if (!desc)
 		return -EINVAL;
 
 	memset(&desc->attr, 0, sizeof(desc->attr));
 
-	desc->attr.edge_flags = edge_flags;
+	desc->attr.flags = flags;
 	desc->attr.line_id = line_id;
 	desc->attr.line_data = data;
 	if (name) {
diff --git a/include/linux/hte.h b/include/linux/hte.h
index 8289055061ab..1fcc293fb054 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -10,7 +10,7 @@ struct hte_device;
 struct of_phandle_args;
 
 /**
- * enum hte_edge - HTE line edge flags.
+ * enum hte_flag - HTE line flags.
  *
  * @HTE_EDGE_NO_SETUP: No edge setup. In this case consumer will setup edges,
  * for example during request irq call.
@@ -18,7 +18,7 @@ struct of_phandle_args;
  * @HTE_FALLING_EDGE_TS: Falling edge.
  *
  */
-enum hte_edge {
+enum hte_flag {
 	HTE_EDGE_NO_SETUP = 1U << 0,
 	HTE_RISING_EDGE_TS = 1U << 1,
 	HTE_FALLING_EDGE_TS = 1U << 2,
@@ -89,7 +89,7 @@ typedef enum hte_return (*hte_ts_sec_cb_t)(void *data);
  *
  * @line_id: The logical ID understood by the consumers and providers.
  * @line_data: Line data related to line_id.
- * @edge_flags: Edge setup flags.
+ * @flags: Line flags, &enum hte_flag.
  * @name: Descriptive name of the entity that is being monitored for the
  * hardware timestamping. If null, HTE core will construct the name.
  *
@@ -97,7 +97,7 @@ typedef enum hte_return (*hte_ts_sec_cb_t)(void *data);
 struct hte_line_attr {
 	u32 line_id;
 	void *line_data;
-	unsigned long edge_flags;
+	unsigned long flags;
 	const char *name;
 };
 
@@ -186,7 +186,7 @@ int hte_push_ts_ns(const struct hte_chip *chip, u32 xlated_id,
 
 /* HTE APIs for the consumers */
 int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-		       unsigned long edge_flags, const char *name,
+		       unsigned long flags, const char *name,
 		       void *data);
 int hte_ts_get(struct device *dev, struct hte_ts_desc *desc, int index);
 int hte_ts_put(struct hte_ts_desc *desc);
@@ -214,7 +214,7 @@ static inline int hte_push_ts_ns(const struct hte_chip *chip,
 }
 
 static inline int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-				     unsigned long edge_flags,
+				     unsigned long flags,
 				     const char *name, void *data)
 {
 	return -EOPNOTSUPP;
-- 
2.43.0

