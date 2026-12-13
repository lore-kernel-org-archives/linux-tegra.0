Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190300;
	b=ZtUIujNS0FhXzpZL3WNCg6RwYgteVPqRXjfwQDmiGI0+22QcU35Y6ADlZTFIA2H+FL50
	 sNVlHpA1NBp1/btvg3qAAhdP/4bYYZOYMzkpd4vAcKFKAajVjFcGuOxu9aTlZ3cTMM0UC
	 vCzonf18OIAO6ItgSPw9d/dWyCHLlx9p/jPeGIbugvg0BVh5fJWi6/OCUBxG+2VsdTrDz
	 y55tKAiMfkd0FS/iMFw22vpqnlU/b2XjOyBMVCKtmxGg8kvE02mmYxP9dWy4oyu8kty4V
	 DwlS5Q6sqznuZGmk4q48GiaE/bo17G4bIDfZlrWjW629t3j4WjvA08Nmz+8Lyn0NzeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2A7iuU2rN00w0jfA9iHae4gupWGRi+5H92Z/BZ481pg=;
	b=4g683qLSy6u+ljHSCdNxpWFsEhRMGZcfFgKR2Nj5333PwC7OXxkxGjWT4rebU77FOj2i
	 w3505CiblGAu+btIPkn+JAsOuzetCmtUeIXOxdRqY1tpsTkjIFCWI1YZ14VVgRmRlzUYC
	 KofOEWUjBC1b4BGQ6zC0gHb3cyjfYsSR+8vyBaDaPTWYmpzCDXizMWoFrl1ZN+1DWujBr
	 gum7pewW2w71cq+z73rnbousoetTmljywUCB8xeSelHlllcwFY15bfck7+4nxkavD77JY
	 w+mcm5N9W01bo0XueyiWorhfAFV347I66tQpGx7lehZEmWPFhadxkTOZ5FrCLsQAjIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A7/bcwAQ";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CEE606A329
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CEE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7/bcwAQ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1141665f8f.0
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190298; x=1797795098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2A7iuU2rN00w0jfA9iHae4gupWGRi+5H92Z/BZ481pg=;
        b=A7/bcwAQcqWVYzX3nUmniWN3G+xelpJpOkh9gcA39I+oxGoV80WLEjN8EtQJhABDo2
         bXQj4l0cKExZyMCxHc8LMA3erELKr2NflaHv1dyFfmZTFH4PVF6nfPZqS1YaNTI0Dtv9
         nM2SWIoX/hbi9QHAWx1/IBdeRfbnDfHWmljMMpuXEtn9K7sakmyg416s/wEWEaN421B7
         ONAambg4GOjK8UUiCcki3i59coly7zdkgmlXYExM5j8bbKTxY4wnsiBFLL50WQsFqwac
         XzNWhOpIa7txfu3sR5nqGLCi4qotNbqzTrOUS/rdheiYgc4G8ynaWba0C2JGxtfqo+Y6
         pyoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190298; x=1797795098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2A7iuU2rN00w0jfA9iHae4gupWGRi+5H92Z/BZ481pg=;
        b=IvkHwG8L/NhaR00HR6Za7vOMyF3x9MYb9VW+ukt4HrmINO2jc8847WrMt0sGr9Yyva
         0KlQwF5C/Zu1Q+One/ijruIGzaJAeRXz3z6IthQvw9HeOM6hcndmUMbE2UmOuFSxD6q7
         kd6cAyJx+H8LURP8MtH/IehsPJ3VG0SGvR2lTpsEt88ivFhMlDyFE8V98eWTK30lkuF5
         fSrVQdBvNSwa37KB659497p89UkOydwOGO6QOkeiTctBgT0QmaTwqAak1WET7YaMMd/H
         JfFtEtKbIC/MO38iPEQK/LT0FwF2pNelj3akRAUV2suG7hjg58Z26x5ixOKNl017Ce5v
         SCBQ==
X-Forwarded-Encrypted: i=1; AL+hErFxUOZO6L6vGVs6H0VTwMOqWgDcn9xSkuVxJBLrHIDH+AyqrDS5N02pBBS2GhFk+0QbfqlCbOgc9byHFg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CcV3o8mcUL5HJg/uw/Z43rowUfTTIOLd+vvCf2WluXwcKuSDI
	50ajqpLKL+Uj2Zq/1i0Qt7mPFKnL9gXImZz0uex7zqL/U2jYKFoeu/6X
X-Gm-Gg: AZFdTZchem6G+4/E8F6ez1exIYFX8RMTxnc13fudiGO+ZtPsdknPzrzIWVqNQhy97gW
	Lw8hs91SYSpZIFEzU6jZsL1WR7O0Fl6MAIA8aq/qZnmztyobj39RlQmEyCZHA5312G3sF2N8dw/
	UKqg/FRfL/BNarzk77ZMsL8qRqmz/fayKDwYyicd6vyBE82nJnRwfPP+hAsTn7e/1uUHGV7RL62
	AdRH/ei5YO2c1gsUgxoe+XheDHPBj56v55+J8ogBeV3NmZF3tq+fsWa+gkrHKuVje5Ycc0cVl+W
	KjGmTTKjh4FMvTAf3TEkgNwkBilSo6fWnUBZUY7Ib7magkFzLgYhMAVdUZIAXM72EUho4WSdoUd
	z+QcmYk36P8NeDeCEFxZHaGvOv3oD80ShCKlpV6CKKU9ZClwtmjTEYmuu+gqFS0y/SrXGg+1mmO
	cIDPJ2gnXr2feMt4bwAsA1Ws2PTMd630AS/ZXeaGx8XZeDgPyL3XK60N3rg5Nm5E38KswYp2byO
	otUaM2ak6qI7WNHT19AWzWSTYKhslb2Jf8R863Hr2tW5CDp77qPUCV+GBu8wzbhZPrrkkYCmNm1
	ySE1d/UmxBJSN5E2E0j1HrdqdCCGgRqN8JtmzAx9XGv4S/YTinBmkSGRjQzmv0MsIQnSDlW/p+7
	YBGEqSQ==
X-Received: by 2002:a05:600c:638f:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bc3477d97cmr95211775e9.0.1797190297930;
        Sun, 13 Dec 2026 11:31:37 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:37 -0800 (PST)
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
Subject: [PATCH v2 4/4] gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain
Date: Sun, 13 Dec 2026 21:31:27 +0200
Message-ID: <20261213193127.2934478-5-eli.gavril@gmail.com>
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

HTE timestamps are in the provider's counter time, not in
CLOCK_REALTIME.

Requesting GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE together with
GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME is rejected today. Accept it,
request HTE_TS_REALTIME from the HTE provider and report the timestamp
correlated to CLOCK_REALTIME. Combining the two existing flags needs no
new uAPI flag, and an old kernel refuses the combination, so user space
can tell whether it is supported.

The line request fails with -EOPNOTSUPP if the provider cannot
correlate. If the provider loses the correlation later, the line's
events carry a zero timestamp.

The HTE request now depends on GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME,
so toggling that flag with GPIO_V2_LINE_SET_CONFIG_IOCTL restarts the
edge detector of a line using HTE.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 .../gpio/gpio-v2-get-line-ioctl.rst           |  6 ++-
 drivers/gpio/gpiolib-cdev.c                   | 47 +++++++++++++------
 include/uapi/linux/gpio.h                     |  4 +-
 3 files changed, 40 insertions(+), 17 deletions(-)

diff --git a/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst b/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
index 6615d6ced755..b40c83670bc4 100644
--- a/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
+++ b/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
@@ -77,7 +77,11 @@ The edge flags, ``GPIO_V2_LINE_FLAG_EDGE_xxx``, require
 and falling edges.  Requesting edge detection from a line that does not support
 it is an error (**ENXIO**).
 
-Only one event clock flag, ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_xxx``, may be set.
+Only one event clock flag, ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_xxx``, may be set,
+except HTE with REALTIME, which gives HTE timestamps in ``CLOCK_REALTIME``
+(**EOPNOTSUPP** if the HTE provider cannot correlate them).  If the provider
+loses the correlation later, such as when the kernel changes clocksource, the
+events of the line carry a zero timestamp.
 If none are set then the event clock defaults to ``CLOCK_MONOTONIC``.
 The ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE`` flag requires supporting hardware
 and a kernel with ``CONFIG_HTE`` set.  Requesting HTE from a device that
diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index 74be03cc3f01..f90a25a6dcc8 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -553,6 +553,11 @@ struct linereq {
 	 GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE | \
 	 GPIO_V2_LINE_EDGE_FLAGS)
 
+/* subset of flags relevant for HTE edge detector configuration */
+#define GPIO_V2_LINE_HTE_EDGE_DETECTOR_FLAGS \
+	(GPIO_V2_LINE_EDGE_DETECTOR_FLAGS | \
+	 GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME)
+
 static void linereq_put_event(struct linereq *lr,
 			      struct gpio_v2_line_event *le)
 {
@@ -573,11 +578,11 @@ static void linereq_put_event(struct linereq *lr,
 
 static u64 line_event_timestamp(struct line *line)
 {
-	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
-		return ktime_get_real_ns();
-	else if (IS_ENABLED(CONFIG_HTE) &&
-		 test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &line->desc->flags))
+	if (IS_ENABLED(CONFIG_HTE) &&
+	    test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &line->desc->flags))
 		return line->timestamp_ns;
+	else if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
+		return ktime_get_real_ns();
 
 	return ktime_get_ns();
 }
@@ -688,7 +693,10 @@ static enum hte_return process_hw_ts(struct hte_ts_data *ts, void *p)
 
 	line = p;
 	seqno = line->hte_seqno_base + ts->seq;
-	line->timestamp_ns = ts->tsc;
+	if (line->hdesc.attr.flags & HTE_TS_REALTIME)
+		line->timestamp_ns = ts->realtime_ns;
+	else
+		line->timestamp_ns = ts->tsc;
 	line->raw_level = ts->raw_level;
 	lr = line->req;
 
@@ -727,6 +735,8 @@ static int hte_edge_setup(struct line *line, u64 eflags)
 		flags |= test_bit(GPIOD_FLAG_ACTIVE_LOW, &line->desc->flags) ?
 				 HTE_RISING_EDGE_TS :
 				 HTE_FALLING_EDGE_TS;
+	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
+		flags |= HTE_TS_REALTIME;
 
 	line->total_discard_seq = 0;
 	line->hte_seqno_base = line->line_seqno;
@@ -1116,13 +1126,18 @@ static int edge_detector_update(struct line *line,
 	u64 active_edflags = READ_ONCE(line->edflags);
 	unsigned int debounce_period_us =
 			gpio_v2_line_config_debounce_period(lc, line_idx);
+	/* the HTE request carries the event clock: a change needs a new one */
+	bool hte_clock_change =
+		(active_edflags & edflags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE) &&
+		((active_edflags ^ edflags) & GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME);
 
 	if ((active_edflags == edflags) &&
 	    (READ_ONCE(line->desc->debounce_period_us) == debounce_period_us))
 		return 0;
 
 	/* sw debounced and still will be...*/
-	if (debounce_period_us && READ_ONCE(line->sw_debounced)) {
+	if (debounce_period_us && READ_ONCE(line->sw_debounced) &&
+	    !hte_clock_change) {
 		WRITE_ONCE(line->desc->debounce_period_us, debounce_period_us);
 		/*
 		 * ensure event fifo is initialised if edge detection
@@ -1189,12 +1204,6 @@ static int gpio_v2_line_flags_validate(u64 flags)
 	    (flags & GPIO_V2_LINE_FLAG_OUTPUT))
 		return -EINVAL;
 
-	/* Only allow one event clock source */
-	if (IS_ENABLED(CONFIG_HTE) &&
-	    (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME) &&
-	    (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE))
-		return -EINVAL;
-
 	/* Edge detection requires explicit input. */
 	if ((flags & GPIO_V2_LINE_EDGE_FLAGS) &&
 	    !(flags & GPIO_V2_LINE_FLAG_INPUT))
@@ -1230,6 +1239,14 @@ static int gpio_v2_line_flags_validate(u64 flags)
 	return 0;
 }
 
+static u64 gpio_v2_line_flags_to_edflags(u64 flags)
+{
+	if (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE)
+		return flags & GPIO_V2_LINE_HTE_EDGE_DETECTOR_FLAGS;
+
+	return flags & GPIO_V2_LINE_EDGE_DETECTOR_FLAGS;
+}
+
 static int gpio_v2_line_config_validate(struct gpio_v2_line_config *lc,
 					unsigned int num_lines)
 {
@@ -1457,7 +1474,7 @@ static long linereq_set_config(struct linereq *lr, void __user *ip)
 		if (!(flags & GPIO_V2_LINE_DIRECTION_FLAGS))
 			continue;
 		linereq_update_desc_flags(flags, desc);
-		edflags = flags & GPIO_V2_LINE_EDGE_DETECTOR_FLAGS;
+		edflags = gpio_v2_line_flags_to_edflags(flags);
 		if (flags & GPIO_V2_LINE_FLAG_OUTPUT) {
 			int val = gpio_v2_line_config_output_value(&lc, i);
 
@@ -1740,7 +1757,7 @@ static int linereq_create(struct gpio_device *gdev, void __user *ip)
 		if (ret < 0)
 			return ret;
 
-		edflags = flags & GPIO_V2_LINE_EDGE_DETECTOR_FLAGS;
+		edflags = gpio_v2_line_flags_to_edflags(flags);
 		/*
 		 * Lines have to be requested explicitly for input
 		 * or output, else the line will be treated "as is".
@@ -2332,7 +2349,7 @@ static int gpio_desc_to_lineinfo(struct gpio_desc *desc,
 
 	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &dflags))
 		info->flags |= GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME;
-	else if (test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &dflags))
+	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &dflags))
 		info->flags |= GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE;
 
 	debounce_period_us = READ_ONCE(desc->debounce_period_us);
diff --git a/include/uapi/linux/gpio.h b/include/uapi/linux/gpio.h
index 5515b718886e..a63a8c6344a9 100644
--- a/include/uapi/linux/gpio.h
+++ b/include/uapi/linux/gpio.h
@@ -67,7 +67,9 @@ struct gpiochip_info {
  * @GPIO_V2_LINE_FLAG_BIAS_DISABLED: line has bias disabled
  * @GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME: line events contain REALTIME timestamps
  * @GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE: line events contain timestamps from
- * the hardware timestamping engine (HTE) subsystem
+ * the hardware timestamping engine (HTE) subsystem. If combined with
+ * GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME, the HTE timestamp is correlated
+ * to CLOCK_REALTIME, or the request fails if the provider cannot.
  */
 enum gpio_v2_line_flag {
 	GPIO_V2_LINE_FLAG_USED			= _BITULL(0),
-- 
2.43.0

