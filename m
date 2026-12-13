Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190296;
	b=O81gliyR2L5+xZs0pzgrpgx3T1hDSG0U1m20Fy9vp4V9ZhQpPznIvZxUS0txF5/17SVY
	 6Uik1PRSkBOHmQ8xgECMbZMcKK0Fm+i0O7aBw7QwH1U7BWMDAti++PljKzoJmIDbhkMs+
	 GEZj9Fa17T5mxgXIsr99C/SzonNgSn3s02DoQ+eniVBtv39PhtlKJO1B5ttEehWGMbDC/
	 UDcDPFqXCzwU+WH5y2PKvXGkTlSeEALDuQmiZ522DX/AQBcDsbCLCeA21ZaATmbDjG175
	 f+45D9EQuqxouOFdJ0tBMHrx5UKwTSFcASWM6JEoCLHZDTBuI4I+/qzwN8BC37iBZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
	b=yUlKIz/89Hk8mIJcefg6x6hMmGgL06kaWUvpW2GLx69iacSIRfM/PCLDO+fsOvt0l0f0
	 XeUM4R07kiqOmDkRRuegkrkArcmJ2zPs7zYE8MYlHxJUWLx83/hG16KUak/dKQGmNHd/Z
	 JmlwxA00fEx42/C9L7P+uzpcKj7OhF0M986wrTlkxodqlriOiadeFTaSnnF63XmTyiZjl
	 m8JTLbBX49BjLPMpcWAZiXAQZDhwCX560+04XTeBkuqtOes/nBjJ5dCJPQuil0BKxrEhg
	 V3flusGrwVeSXCpNVOLSgLhG666guVQtDmYys/YqkaGc5GYFCyeJDMH3+VmDNaIdddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXyoEHLA;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3E9606A31D
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXyoEHLA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd81927addso1985565e9.2
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190294; x=1797795094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
        b=BXyoEHLAJJbgTtRqmODX0FTrHmdttq2S4AkGGWxI5l3MUcYPVMYc6RHyMUvduDpm8l
         LeAgShzyigUQLuMcqJc2hcGIFm+huUg3spUWc4muQX5IigJSDJIq6Buj5sdEF5CQiki7
         oKx12WTJQzNGK0gYAjQQPYwlQ08o3qN2AkGAMhQ4lweuaT/kvmxiaJgs1dL/WqSPrFrX
         kwmFSSNSsbajd/OGXorVxL+nQCLofrUuNpFg40117rJ3pBthWDIN1N5CJO8FL2U/Lqw+
         7XuLxDBg+0LS4iiJW0g9hBc/u9ViuoGvqkgm5Gy5/XQ6swe3oEf02HCln8bWelz+LDQP
         mcwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190294; x=1797795094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
        b=zhUjSap/p7it6AjCHg8q1Vl8RQOEFfrpiFPZkTU8xfvHd9i4xz9Mb3P9BaYu2GiPPi
         julFZV8cEpDtSAeMHSWbtujiXPl0IogjaX1KAl+rk9HoWYyfOMyf9rLMH62jfQe7z9El
         kX9Woh+h6QiX/0S5UVCLPGTda2fgL9OiTyUubjfTIId3H44v2mnVEZe/XefIBA9wsJZf
         1fzFsi2XYr1Ts0rvo5Xvhwa0zxtzd8aF8Ca34Dw3ZEl+UwMK/bp9VbcJMKTla8Y/ftzH
         kGqO1sMbtnD9gXANQohl47yYE7Vm9KEv0tmjmB+0qEY10rX2C/c1ieRkOUdSgcwqrdbl
         EFyQ==
X-Forwarded-Encrypted: i=1; AL+hErG3UiR0QMqd2qyPQsEyobz3wi3G2jLM5823/R2ruKm/XeWYiJXAHIkUrv2gTMOsjprxohDFrxzCf+eeIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+UqycleT0WQjgocvGjd8nBizN/KTLIvxVYsdFgqp14hgHnjjH4
	FFKzrpMe0MxWZio1nGUJkH1ymVVdRaEB/LbYvvt3pMYgQ6h6QNHwubhK
X-Gm-Gg: AZFdTZdlnLl/1iyoQbczCnN0t99Bg/cEfWtidhpB7V6zcMrRsaOvL/Lz8kPAt6kEGKf
	QD3IzmqqnZrtG3KFwxiGY8ScD8GKm6JjWAqpF0RHZ2kpN3pC5Cl0NhrJwBZMf/PklFoJf8ooawD
	ecPqr/i/v4YIg6GmEibQ8p/hJQ9d/XD6Q+SPWKuZh2CT/MmEMwzkuZOq4G0U4cUKScR5UA9j9H9
	XJPh82C7JznBil7WCFO3Cpex9eEYCgpbUjUFL6EDUzHIppkB7ujk7HbesXsAUhde+VpkpObKqbc
	U+1qidhhTZhYWUZpvH2kNKLnPM+s0TQcL48FGEnL9jJR8PrD8cEbWHVWj+hfdI/z6q4JBtr1A5Y
	0p9mjkCUfW9b1agktz9YbWgtPQ0EsrgT1spursih2tV1gqW1/YznOiFlb+oRZxt1R7vyo3DDaOI
	XNOJQ0poDO/THtL/K6JWIRuvttjilDm8mBzI8YQESZ2HqlE+5c31yFyJUUeQwmgVRdH5hXxr2kf
	Lpambrkdm2ryKXHfdJeK9/I16cG6OP+Xv7OwmdHpQACUD7SJPX+40PqACaM6MxtMMW3sx8OpqS+
	3xcuo6khKlurH36PaFzDq/peOSHZT+hRRO3urLCNLY0cHIesXBgEq6Zg9Ox90meV6sfKmqLFaRZ
	g/LTO
X-Received: by 2002:a05:600c:4e15:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bc34d7c2a7mr72637075e9.22.1797190294149;
        Sun, 13 Dec 2026 11:31:34 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:33 -0800 (PST)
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
Subject: [PATCH v2 2/4] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Sun, 13 Dec 2026 21:31:25 +0200
Message-ID: <20261213193127.2934478-3-eli.gavril@gmail.com>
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

HTE providers report timestamps only in their own counter's time, not in
CLOCK_REALTIME.

Add a realtime_ns member to struct hte_ts_data for the timestamp
correlated to CLOCK_REALTIME. A consumer requests it with the new
HTE_TS_REALTIME line flag, and the request fails with -EOPNOTSUPP unless
the provider lists the flag in the new supported_flags member of struct
hte_chip.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte.c   |  5 +++++
 include/linux/hte.h | 12 ++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index 0a11feaa7b8d..90918f9cdd71 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -377,6 +377,11 @@ static int __hte_req_ts(struct hte_ts_desc *desc, hte_ts_cb_t cb,
 		goto unlock;
 	}
 
+	if (desc->attr.flags & ~(HTE_EDGE_FLAGS | gdev->chip->supported_flags)) {
+		ret = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	ei->cb = cb;
 	ei->tcb = tcb;
 	if (tcb)
diff --git a/include/linux/hte.h b/include/linux/hte.h
index 1fcc293fb054..b2c396b9cb4c 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -16,14 +16,20 @@ struct of_phandle_args;
  * for example during request irq call.
  * @HTE_RISING_EDGE_TS: Rising edge.
  * @HTE_FALLING_EDGE_TS: Falling edge.
+ * @HTE_TS_REALTIME: Fill in &hte_ts_data.realtime_ns. The request fails with
+ * -EOPNOTSUPP if the provider does not set it in &hte_chip.supported_flags.
  *
  */
 enum hte_flag {
 	HTE_EDGE_NO_SETUP = 1U << 0,
 	HTE_RISING_EDGE_TS = 1U << 1,
 	HTE_FALLING_EDGE_TS = 1U << 2,
+	HTE_TS_REALTIME = 1U << 3,
 };
 
+#define HTE_EDGE_FLAGS \
+	(HTE_EDGE_NO_SETUP | HTE_RISING_EDGE_TS | HTE_FALLING_EDGE_TS)
+
 /**
  * enum hte_return - HTE subsystem return values used during callback.
  *
@@ -42,12 +48,16 @@ enum hte_return {
  *
  * @tsc: Timestamp value.
  * @seq: Sequence counter of the timestamps.
+ * @realtime_ns: Valid only if the consumer requested HTE_TS_REALTIME: the
+ * event time in CLOCK_REALTIME nanoseconds, or 0 if the provider could not
+ * correlate this event.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
+	u64 realtime_ns;
 	int raw_level;
 };
 
@@ -157,6 +167,7 @@ struct hte_ops {
  * @xlate_plat: Same as above but for the consumers with no DT node.
  * @match_from_linedata: Match HTE device using the line_data.
  * @of_hte_n_cells: Number of cells used to form the HTE specifier.
+ * @supported_flags: The non-edge flags that the provider supports.
  * @gdev: HTE subsystem abstract device, internal to the HTE subsystem.
  * @data: chip specific private data.
  */
@@ -173,6 +184,7 @@ struct hte_chip {
 	bool (*match_from_linedata)(const struct hte_chip *chip,
 				    const struct hte_ts_desc *hdesc);
 	u8 of_hte_n_cells;
+	unsigned long supported_flags;
 
 	struct hte_device *gdev;
 	void *data;
-- 
2.43.0

