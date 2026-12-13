Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190162;
	b=KBE+BeZFtO346PBPWSFXGIb/jUoD+UFFpU0TZXQ6nxitiR6uPCL4GbxqJsLe0ASfHh3g
	 K3wXn8NxTQULktjf3V2tdJhSOxFEnn1U/+2ZjGtJSjMOmHEUWWTVg2vQwMh+yIlcquIo+
	 qdNZ3qCXWzrkybMRXO9YgUNCe0LcascS5xBP6zv48IOzrvSZnHpsjNcJE+Hs7MkLup7f7
	 pWG5b8WDeltllxEk58IdZ2aBZQT9Pd9MiG/kOBuXNvgZqyeKfhgzpG1oakrsev8khyGNQ
	 KlPNnfVnKPsYiex2QoseV8psPYNIgNFP8m6x8Ms1jDgV5MmgHueaeq5kb0+3IyCsQ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
	b=FpJsl2KGZGkw+uQI8fZ3nWh3iNQ5SgNmkf7UgYdWNBem4fD02v0c5MmWxapHIdWhADA0
	 xKxaXMN6HaV6CYjDsP3811U6ayvwlasO+BA66hQwl6V0efpH0sOppsYg3yvM6ghtX/CGG
	 Lf7Ob9tzjZPLmvFi7T2EsMvLr2+P8ibfTsoJpTOM6KEABceKjrYw1P6LHJpgmbG6TL/QY
	 JhZuGu9d3WAkPMdcoXCdIek+8o9HUR0a7KBVobRtz+JpbWBPH6xkNJfUn82gDP/zFu8zc
	 qgpFFSyEpHdp3JFeh6q/sSPMZr95zjB1EFYCXqvanaIVE1LUNmOaevi/MpP1gsXLyPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BASQIUhK;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191E0606A32C
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191E0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BASQIUhK
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1810340f8f.3
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190160; x=1797794960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
        b=BASQIUhKjeI2tg6d+QWGk9Kywx4IvwdxmWS6L/SC2AZ5HbB2vIcSNiwkeII4TzUgCl
         6Kz7CBq4gsoEulecBpxWJp5DAAJ472Trw+lAxkirSJ+zK9ot/zhQGJHOjqzcEq1PkfA2
         lZMxcMjHl8OwVLhyNSiaOGFi01z3iY9+K7u/+XgTGa1kOFd8kOME2U8tn9uwkfvHm73P
         pZmgYacoaUYEQgNNd2BjwKCRQwsWjAG4iA9FrgQqG/gTtu/8Pbruusr89dD6OTwDM6Qf
         0RroZ3ud75BZNrYg6ehHFfezR/tutaFB5GQv9UI6P5P98D1ZpIitVBzUfCSA52kYgvkB
         xk9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190160; x=1797794960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ixodGB5KRJa3C+NQmc7+u0YZeraAOObYlNXMiJcemk8=;
        b=ZdLJv0r+Daz7EpwfHm5fEb65RQn07tuRlgoGUvhzXRdCKHGLsTDsLILTi9Wga3orho
         Je2DITZb5SmKgx9K2X5GrNln7xabDwmq5jqtmDzft16+2ePR+9bqrm4pRUEWvUa/uIKn
         aW6PeeltdPplkp4anXP9h+aoU/oE/EWVlkHhKWvQjUbF6y31eEWwtMWyfuf3PlhdHN8F
         7Y30xyME1sgdmZQbERraR7qsP70qkk+h/FF6PII3E6mcBrkyrYumwqLkGDcNfCBrLNyQ
         UAweblyVVLANi079xtKEozxCN7p/ieQPXfnlfXdU0SvcjC5UacCGr/SW2p7VFdeaSwyg
         jjaQ==
X-Forwarded-Encrypted: i=1; AL+hErH6Tt5sQy8vXTv7V0GWdyK+ocoWXho8DrfEL1YKEJrFhkUD4SPx8x10nfjVeEfRGTpX0OjeH3ezKMU8mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzdwdkdJaKYgdco2k+qRgw6JO/EogVo+qx0oaT7UU9nOXFHo2D
	gFkumt/mAMDurpFFEfl0Is6mIaNz/aRRg48y9NdFxGQEMnxLRmiAb5Mx
X-Gm-Gg: AZFdTZfdcONeS2e8fHdnJdzFyNqY5ldh/IozMxpfOmy+KGweFWUW1JK3URw/0XYRk6h
	ky8woS0XTzTEd6qMii4twzmE/3ZNIiRL00dw5PmRAYOvE+3mJXLbImMA5fk3257b44S/Oj0MWyn
	9O8FlXIu081wqMrZ+RdjRRbZlmfvSOcQOciPZs6XJ4divQXlFgyU1m/7sF1S83d2jIwU6igLT6W
	ntMD/R2neP0xpWxjOSvIMp+hTQZyW5ia9A9DJK8+9/6q/BjnvEfiiP3xQ+IL7tj16h+uEDw9oAJ
	8X5GOIQWTbMRJPvQaZNDHfTUWsiF2YqqRRypW1NJoJyWLJQ1VsSJno9Pb2vah6dU1FjrQSCfagu
	HUF8NhCyHEOfa1t6pVsrmR0HCQ1m05tjUA/vozLLyDxKNshukR31mB2o6WbXqW8Z65IIc54URaG
	3aGhrHWYDyOw/rSWwOK6UuBEi60/I5nNvxICJifK2RHIB0YRWsQrDP0bgg8/i30LIbfcoB6lfG9
	9bnLDIzK5w6eRFAAVKSnLR8eSj+bYbV7LEK4q1HAklQyaKaClol0SY0qDvMk+w4JCKRCPlQSyNs
	rzGfszHcy7Iv2w3uLOMkA+KhhRrmmNwp4OesWB1Qe1H+RxILdg+9IH5Lf4uzTQV1jWIKsOTlNex
	niAgq
X-Received: by 2002:a05:6000:4513:b0:4a6:a5f0:be41 with SMTP id ffacd0b85a97d-4e55af82ff9mr3807667f8f.54.1797190160404;
        Sun, 13 Dec 2026 11:29:20 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:20 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH 4/6] gpiolib: cdev: keep HTE edge event seqnos across reconfiguration
Date: Sun, 13 Dec 2026 21:29:08 +0200
Message-ID: <20261213192910.2934104-5-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213192910.2934104-1-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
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

Reconfiguring the edge detection of a line that uses HTE timestamps
silently drops events: if the line's seqno is N, up to N - 1 events
are lost and seqno N can be repeated.

HTE numbers the timestamps of each request from 1, and process_hw_ts()
drops events numbered below the line's seqno. Reconfiguring the edge
detection requests HTE again, which restarts the numbering at 1.

Continue the numbering from the line's seqno instead.

On Tegra this also delivers the spurious timestamps that "hte: stop
delivering timestamps before releasing a line" and "hte: tegra194: drop
timestamps captured before a GPIO line is enabled" remove, so those
patches must be applied first.

Fixes: 2068339a6c35 ("gpiolib: cdev: Add hardware timestamp clock type")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index efaa6244241d..74be03cc3f01 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -416,6 +416,7 @@ static int linehandle_create(struct gpio_device *gdev, void __user *ip)
  * @raw_level: the line level at the time of event
  * @total_discard_seq: the running counter of the discarded events
  * @last_seqno: the last sequence number before debounce period expires
+ * @hte_seqno_base: @line_seqno when HTE was last requested for the line
  */
 struct line {
 	struct gpio_desc *desc;
@@ -481,6 +482,11 @@ struct line {
 	 * last sequence number before debounce period expires.
 	 */
 	u32 last_seqno;
+	/*
+	 * HTE numbers the timestamps of each request from 1; adding their
+	 * numbers to this keeps line_seqno increasing across reconfigurations.
+	 */
+	u32 hte_seqno_base;
 #endif /* CONFIG_HTE */
 };
 
@@ -675,26 +681,28 @@ static enum hte_return process_hw_ts(struct hte_ts_data *ts, void *p)
 	struct line *line;
 	struct linereq *lr;
 	int diff_seqno = 0;
+	u64 seqno;
 
 	if (!ts || !p)
 		return HTE_CB_HANDLED;
 
 	line = p;
+	seqno = line->hte_seqno_base + ts->seq;
 	line->timestamp_ns = ts->tsc;
 	line->raw_level = ts->raw_level;
 	lr = line->req;
 
 	if (READ_ONCE(line->sw_debounced)) {
 		line->total_discard_seq++;
-		line->last_seqno = ts->seq;
+		line->last_seqno = seqno;
 		mod_delayed_work(system_percpu_wq, &line->work,
 		  usecs_to_jiffies(READ_ONCE(line->desc->debounce_period_us)));
 	} else {
-		if (unlikely(ts->seq < line->line_seqno))
+		if (unlikely(seqno < line->line_seqno))
 			return HTE_CB_HANDLED;
 
-		diff_seqno = ts->seq - line->line_seqno;
-		line->line_seqno = ts->seq;
+		diff_seqno = seqno - line->line_seqno;
+		line->line_seqno = seqno;
 		if (lr->num_lines != 1)
 			line->req_seqno = atomic_add_return(diff_seqno,
 							    &lr->seqno);
@@ -721,6 +729,7 @@ static int hte_edge_setup(struct line *line, u64 eflags)
 				 HTE_FALLING_EDGE_TS;
 
 	line->total_discard_seq = 0;
+	line->hte_seqno_base = line->line_seqno;
 
 	hte_init_line_attr(hdesc, desc_to_gpio(line->desc), flags, NULL,
 			   line->desc);
-- 
2.43.0

