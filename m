Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436229;
	b=KdS44cjqq8vpFszrVH4zmr0g83rHRvc899Ad97t/5h8GO7TZLzXb4Zm+myApcrbaZfqV
	 H5OD2PxuHcucVgKlTtbMYxQcfpQhumsExcg3sqots75/giOfO4fU9Wi8H4fSsatPZ1ugq
	 SsgiC+qMKdm3UFZ40NsIVpc2KPfAOsFMeoEFJoyl5tX4C/7dzdDNr44kDZOFBQXbMRbGP
	 GZi3n/8tagTPwboqPjGeGeXBKhKO73iryn9hWe5mpx8r9g9sNsCgFQudphvlgrQ4ii08K
	 buKHsez/Dr245E3MPUgL+MjLVtpJ2Z3HfhTsmAoYLvN9A8r3uxUMjo5QMp0G5FnnEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
	b=v0EtxZov7jNaIkN+KblCWrQT5o/SJ4Z1NEt7zXUjLsK6BP323uaI9ESLt29B7t1i2S+w
	 ofMO4FBugTssq3eHdrcfZ3Pvl2cl2sjJND1XHcVedw//3JJRpUfM9+S9COjK2m+cDT12t
	 HUh5Qr1vsjhe8olp4WG54iULE05IbIhyvpxe7NaGxpZxBAk0mj8BtCDyozPsQnZwJKku4
	 sWdjjvC31t0rLgJpcuOGJ8wetLPUheWrvnmWjtEvRcwe7fAGbBqfHABuXjnKBvvuW60mL
	 GRxz1EmIvEm5YbZauZbVhNxZZD9qc76X9tz5rCskYz0RIC00VIBdo43SwPXpN969VOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=past6Tpo;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946B0606A333
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=past6Tpo
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso19537471fa.0
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436227; x=1798041027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
        b=past6TpoI89iTTmo3RP5bI2du/QsX92IZj57GrvQqwsxGytu1sBPE6HMHhohYoxvVF
         eI0fCF3hTMNbm79hf1mTyNfL7vqeyFPBMaLuSSjSZgNoR0ii00Khfq9Btw+VyouGiFOH
         oN2+6htsmCu3LRPt6p3jLMJ5rfQjaRcPnJXxzfb9IEdycDSCYkf2joOREuKwqxMG1JcO
         CAPWsorktTWlt9GtBBKpf9/hfJ5EICFbWqjYXcYelqfr6Kq4HvIf100+jBBmus4mRY9/
         CSrkRnVcBqgSPBBmAAmuQUHZYOFKXrKUNkl1E7oV8w0Djw5pQkXC0om/fnmoC3qkn0b5
         Ra1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436227; x=1798041027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
        b=pVfD8Gav1YQoR0NT+d6vygd8FS6cJG7sJrqsEYFEsIea3JNSB0VZZhDxVo68VABUfF
         bT3RJb49mTV2WUMQgX2FSKFfAH0fjro3XIwMLRyRDSEU3/IYlO9RP3ursgnFR1ZVni1O
         hzZgdHaVUrM8GmrV0DOvjO9uTk3eWdY73GTKFFbBuqrIA/cAyFVIDp7HFsog3/F9VFOp
         xaVds0t+iju+UB9EagJvtf2WQJ1IA1NGDXYAP6tzELJ4O4lguwxFM4lTnPiiCK/eD/Ox
         Ba2tnpX8yPALQS06qNgQCV/qh+pRwaXwfzL8njrBqpcB1EAMbksawKAlFuCwlDMYPOT3
         B/ZA==
X-Forwarded-Encrypted: i=1; AL+hErGynEVVCbgXv6O9PV9SkT1PRKm0KUZ2DlPNxfO5xUIPdnijAIKBEA1J4I+RMYK8gw0Kmj0BiAuRSywxtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwF6sSLtiU9pmTuMZyK5ZIYX3bsh7EVVXtI584fDiGNja6ze49
	qKmMU4HlsN9oUEjlWsN77XeI1y5xnZEqjymvDQvJL4RU17yRySJTJbwa
X-Gm-Gg: AZFdTZexh0JvvX4D/q1peyHhag5G6PrZWjTx2EmGwDUESSBc1aUiR2r8pwr3/LnyX9K
	EBgukrie7iMYcs+HGDcPjN6g+nT7n+Zd0XESngz80miQW1MxnoSzaTZrmCAcmmFuwQY/qp0bPkS
	ruWx3Oytwm6gF1bXB1dSR9LR3KQPMawjSznoNDHQyBuecbIEpeaJS5hnansyAc2ShfiaiTekJ5H
	JQR199mAqrQNFRwEI6hUVx3bXo2txLJoDuA8eXJ5a5b571EkGzdeXRWxRRoscvNPtHdQIHcuvKT
	ffT1pImG8KPtGlj25WXWm6RpN+4nWm8/FT7mt+ELS7eFsrT4g/EiaWR6bdvNbK+Gc0kXsAJnRiv
	DlPsAbIM321iuU174wnao/OuKWGGx+BDUm3H4+CCRTeYucyjr8Su9YGKraJ7hxhkcvJMpbdABqf
	L42FXxHJqdxtC9EGVx1r30YlfA3KcnpT/++N4o3rM4/GjJcg0ZMGbh6fALpG00znEA6JYPqkQ9o
	vhCMpm97NqeREdAAgI/sAo1GfhxyqRhZsujrvBjKNV6Ytbad2+KSZEw/ajFLQQuEltmw582K3G+
	J0Vw2+T7lu9JNiaM0PewLFulNz0uhwHunajIWGlvqNz7HNwtIiJanIGceLkbphpESWWP2lCHRgt
	ip2pU61U/EHS1ffAsGiGZErQeVjusb4VwM68gVQooEGSggLQhtSnH
X-Received: by 2002:ac2:4c52:0:b0:5c4:fead:5f44 with SMTP id 2adb3069b0e04-5c54dd3ceb7mr889723e87.57.1797436226800;
        Wed, 16 Dec 2026 07:50:26 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:26 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Wed, 16 Dec 2026 17:49:47 +0200
Message-ID: <20261216154956.405944-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 557bcb6f2ca70..6fe9654a7c3e8 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
@@ -6,16 +6,14 @@
 #include <linux/gpio/consumer.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
-#include <linux/of_platform.h>
-#include <linux/platform_device.h>
-#include <linux/property.h>
+#include <linux/of.h>
 #include <linux/regulator/consumer.h>
 
 #include <video/mipi_display.h>
 
 #include <drm/drm_mipi_dbi.h>
+#include <drm/drm_mipi_dbi_bus.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_supplies[] = {
 
 struct lg_lh400wv3 {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
 ({ \
 	const u8 d[] = { seq }; \
 	struct drm_panel *panel = &(priv)->panel; \
+	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
 	struct device *dev = panel->dev; \
 	int ret; \
-	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
+	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
 	if (ret) \
 		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
 	ret; \
@@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
@@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_unprepare(struct drm_panel *panel)
 {
@@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel_funcs = {
 	.get_modes = lg_lh400wv3_get_modes,
 };
 
-static int lg_lh400wv3_probe(struct platform_device *pdev)
+static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct lg_lh400wv3 *priv;
 	int ret;
 
@@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id lg_lh400wv3_of_match[] = {
@@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
 
-static struct platform_driver lg_lh400wv3_driver = {
+static struct mipi_dbi_driver lg_lh400wv3_driver = {
 	.driver = {
 		.name = "panel-lg-lh400wv3",
 		.of_match_table = lg_lh400wv3_of_match,
 	},
 	.probe = lg_lh400wv3_probe,
 };
-module_platform_driver(lg_lh400wv3_driver);
+module_mipi_dbi_driver(lg_lh400wv3_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");
-- 
2.53.0

