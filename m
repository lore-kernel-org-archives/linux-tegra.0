Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190163;
	b=bT/FlVUZzs5m81jrB8LNJFIL8Yvo+9cD3kluXipNPqIbKVSnIUyD2XW3+/0tV5J3rqbf
	 nh8E1YoC0rIGeliAB9dlbd89AyVbo0frOZc04bJwsC6UMOf0vjvW22m1ng41cGln4cqtN
	 hQGp8bxphZtKVyHMKeCJck3udNhRqgT2dPmfuFXflpHAdN9X+OzMG8vHoyx3RC7K7hyNm
	 hyMoz7kAcZPqBQE+8OIZJvmdCo+xLtsgNGCfisPQyOekUOzm7zMM5VPGwDzhtz7trycOt
	 etJ+r6qFH8JTut3MBqBRZTzf9P+q+AiSnnSWs5eNnWRaKv2p2Jfu/s3kW5icFQ3AeyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
	b=5ZQw4co4yRWm/GY88ArdWpJKZjfNItiWAO2NwiraodkYtjCQcj+wPxnzY0anthGMfAJW
	 lwZz58CkzNv7ox8Dh4iLgQHf6Vsk9i26DB8WB1Dvsqcn1Lyj9uRBEZM8ottw0MaCbSbFG
	 xWKecQCGxcSd4TKi8IZzTAdn7nlijF0ZBKoM7VmdY1Rn/OrMUD/wfcMLDFOSnFHIvXmwm
	 sCRFUkfrJbIREYq6PVPW69LQ1NomZwAblYMuRAGAyfnNb4siEw0Lzz0hD0pFajXsIWTm5
	 ShIW8QGY2o3qX6CzTnOaJ+mgfwHQ5u/+hmhLN+b4bdDrq4H7ASvJQ1jdsveavQzOwYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTy0SrbP;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A971606A329
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A971606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTy0SrbP
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc28257948so23587845e9.3
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190162; x=1797794962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
        b=oTy0SrbPuYEXbsW6BzKiHxEmn36jmC4HliWyPKQ4cp88sKjF8PAwi/51rLov6y4uWP
         LlD5nWAQ/8xM7tM7lZyrN4kIT3jCE5VKXOtI7blaVQSCAobC+f6DqlI3EhK/Q7ogvd9C
         nYG3NXe3c963+R3p770x56hfqv2SDe/21XIBMDe1eW2N3qswjHS2DOB9VRFDjX2oBmHL
         LdFdmWwxIOk+HHy3ja3tMSY0bVWE9vmI6sGL6YdZBXCIpg/fZ/Z19sycTs5MVvfIc9VQ
         uSlHUQzeiLUNR3WWO0yntbFLvxvS95SNeC+g3ID/I8u7SLxtH78B5UKoDzZzcd05RSCA
         RgZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190162; x=1797794962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbVASZAWACG7tc58QBWWr9X0hOFP3SRMiKvz5q6PuBg=;
        b=XRMTyVcmYagmwce12bGecgR8Dxw2hL8oWAehYIY5TRY1oZiELPuZ7/39dpHhp0EXJK
         FlAvtVrq2hrPJ37XuFnXBXsSpmj33LAaifckFUyxGfcgQb1fl8l+pMqHUVjl412zkGg9
         lJ2aqZTTCpLX9uD9PRK8Mk3tHLGATFhHSuUQakgp5ihJS9BCHP1O03xrFC310ZBnpWFI
         zmKhVM8YpJYO1XpYhrXOgHvmmbUu5PcwnmblM+hIC+crk+BdJZiAeORsLB1CKmq0+Uey
         rCcNJlpsIHWHNtHQBTIWTJcpOyqaD6jJXQsnVXSTZ1VF4kz0l3pBWZilg/ncNw9p5DIU
         2EaQ==
X-Forwarded-Encrypted: i=1; AL+hErH9Dvm2cTV2cWX09//dVDHT0sEy/Su4JZZvWs9jxg+bgbd/dHhoQkJOW40Klfp3fafSsfFR0XSXwIDCWw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+VRxzGRY/7ovL6GRvKmdoyjOnONHFddCTGV1hNKTQ57qSJZxU4
	OtpV61IlwPwBrA8I2jP/TySH4tW97D5kri1WfBaWpDHSCMJPlqeaIKC8
X-Gm-Gg: AZFdTZeeFsPAsmhHU9Ftk3D3RI/YXxuacnO6p5jLV9B/inVussQs28YN7CRuxR8zZbe
	w2PMTMpP0eOHfbf+l2IbrWCFDMfQyeM/BkkrbGuFIpbojaeLTE3Fb+HJ7eh+TO+PhGfOvZ1MFJq
	C74xCxr+PPktnOKUjKPfKCLaxvisowaxGG5Gy/rQqKFCLnBCjsHV4wiMplSJnz0CR622BNPTLDP
	TOjMNb1iNw6+NIFicFGNCfifdqZ7PWrB1Y9gQkJBV1SE2F8L1eJcKUp1aZz9p4NjqGC/2FrVlx/
	sjl6utsES44T6QvDaXtyEmwVBpJ2TvGt4ikI+d4J1bExt8SaLybuNNuEDaYtsJ6DXCf/KcJpnV1
	Y220U9TcIXgQtaCbuvAl3rfHD+eXslDMiSMJCd8z6cgZPGqn1pFwkQXrt2bocAs0mptMNAf1FvQ
	HV+j3gcmC8Mr81iQ1wjGhuW+nOnf4OhoxOr6vSKOZzWp0PL9+tio+abKTFgSfbE2FJjgwd0j/sv
	DrEy+fJKE/84loNLHFPtJt0UvAY0pPwTG+JK9LtjuaMWL+GMHFCIsPgAlzj+fDZJgJNnVtfyt/a
	3iIMnLGu4vWXA2PUg9JjoJJs9EFgRg3UUwgzGE7fgbjBXEOUtrKuSxhQikLKgzTS7a1O32M/nYY
	Q3YvG
X-Received: by 2002:a05:600c:4f16:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc35079073mr93440225e9.31.1797190161982;
        Sun, 13 Dec 2026 11:29:21 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:21 -0800 (PST)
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
Subject: [PATCH 5/6] gpio: tegra186: clear the trigger bits before enabling timestamping
Date: Sun, 13 Dec 2026 21:29:09 +0200
Message-ID: <20261213192910.2934104-6-eli.gavril@gmail.com>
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

tegra186_gpio_en_hw_ts() adds its trigger type and level bits to the
line's configuration without clearing the ones already there. Freeing
an interrupt masks it but leaves its trigger bits in place. If the line
earlier had an interrupt on both edges, for example, later requests for
rising-edge timestamps also get falling edges.

Clear them first, as tegra186_irq_set_type() does. A request that
selects neither edge leaves the trigger bits untouched, since they
may belong to an interrupt on the line.

Fixes: 10e4afd6cc4b ("gpio: tegra186: Add HTE support")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpio-tegra186.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpio/gpio-tegra186.c b/drivers/gpio/gpio-tegra186.c
index 6ee18b150b5c..1c005bd738ac 100644
--- a/drivers/gpio/gpio-tegra186.c
+++ b/drivers/gpio/gpio-tegra186.c
@@ -345,6 +345,11 @@ static int tegra186_gpio_en_hw_ts(struct gpio_chip *gc, u32 offset,
 		return -EINVAL;
 
 	value = readl(base + TEGRA186_GPIO_ENABLE_CONFIG);
+	/* neither edge: the trigger bits may belong to an IRQ on the line */
+	if (flags & (HTE_RISING_EDGE_TS | HTE_FALLING_EDGE_TS)) {
+		value &= ~TEGRA186_GPIO_ENABLE_CONFIG_TRIGGER_TYPE_MASK;
+		value &= ~TEGRA186_GPIO_ENABLE_CONFIG_TRIGGER_LEVEL;
+	}
 	value |= TEGRA186_GPIO_ENABLE_CONFIG_TIMESTAMP_FUNC;
 
 	if (flags == HTE_BOTH_EDGES) {
-- 
2.43.0

