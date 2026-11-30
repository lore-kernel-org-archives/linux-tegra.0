Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038950;
	b=AmcsHDLxTkwpAHg0YX4uCYXz49hu9M36nEKy9pP55qRnxYD14BuPXeklfdwRW0DBW6dE
	 ZMDEZUUs4MzhcwAeFVggJGMWZ7wmmrLpZgmgWTdyEyWvOc34P0MR9/DmiEgQ6rcFgLaOq
	 RNylbX3zjRAQVVjZSOltgfO+GDDiA2a62Ff+BqgMNHnjyYdVKGPpLa9j7KUZxWqKvge2C
	 jDFR3A5YF2BQzFL3QBP8ikbvy2idMchmlVcioBrW1WKu0S2Io8xh6HAtPd0kXOcQeGhkg
	 jQrW+5CoTVqO0fFGUEoa7FSnoUY2tm0ilDy5spveeGI0RLvIP3rjecrUD/nmNa8E/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
	b=d+zoqj36mPugotLne+8k+/sQsRF5L2GNP7ZhFwglv8D59fUUZKaGSInRKaMnKiYAyvlB
	 y58CsL8LrxD6S6HdpBy8Sy0D/upzbtQgvnKT5A/lNZncSShhEUqdM1yq24Kx+DD3ZjnEx
	 raotIrpTUxLHxlZK+7lmsc+I9d6OoY7KHlCZTM6apB3e1oEw84T02D8zC8PdslwEVpEUs
	 ktEeEU4fdy2z/QDIla954MpEEjFsn5AybjCFH5OrKimtd5CUIvqAxisWFsD1aFs0ux5Tp
	 Knwi91yjueNTc2zrP7U1zCtD201QcVwWruVQHbdRX5ckILu7EkzbrNx4ZwdbkPXs3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xr/Hg52a";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB30606A338
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB30606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr/Hg52a
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5188e17487so713834466b.2
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 03:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038948; x=1796643748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
        b=xr/Hg52aiVku6mRRFFtmUdrW38ckCQsfwVV5BpDGwMkvcCOa0VqpKKR9GG47+dtb20
         JB48rp/SDSrLLdQ2iUqZhziw92Bh1/xpzqs2ct3uUK9iOfVxn+XdPzwAVxTWD6n+grjf
         30t1KAqCLZSOXdQjKouM3qVxvuRvWjZoJxuTMwu/JssouQJ788SYkuYSk1ch4Q2HTor4
         h0otqPo1YCh1jvHYvMj3MggLSsDQ2lGHtDTPfzyQRT0p9es1coNIO4jScw0og8DKJzra
         2aaJ2aZnQhKYlzMRQemNAfsvf/824QYp1eeqBBWIWJdnLHg/k8P7tITLgTNpQS546oTW
         HLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038948; x=1796643748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
        b=LarSSQ99AS0edCigt4dHn6wuA2kc7b5pxgbx8dSNmYtay3lIbo35+pZtDqSyhgpBbJ
         2G3ju+y1v0O0mDckn0ykKIf+bVYU82f7s7vHu/8rMAyQuA+xweiMFuIa7ZCb4DydW4Q1
         NygHgC4LqjTICs8Q+HSwq9gkQpc0EwZKBq0Kuq6sEI+AC5PIHQkLkJaSufDRfuwSXaYX
         j6e4tjNqGbERiLQcne4ErNNPM7ylNzjzrcpZLbGfd7M6/KkZEHJDlAicjL9WqQxZxBRC
         ymw8AJA6rYqDjrQr2w5u7P1Nq8B5yBNCSiLjAy3URsS/lw9wcZ/ikSKUA7Rxwv7/J6UW
         WnEg==
X-Forwarded-Encrypted: i=1; AL+hErHEJvjqqtj5PmJjofRdipip8njOzZNyQZY/Rbs9dK56WuFo4SbTpzDhePN7yaEf7r+f8X4FrCZBDrMYdg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ve5R0XvyfBQyYfkHL75szY0klylDo1tUs6I1W8i5DjWN1kHun
	Ie6j7s7hz0JZCKwzjybjC7xFGTu6Xi6Husvvhv2slLOkqPMBxXA+Ss4/
X-Gm-Gg: AZFdTZe+FA1T8svokuy8gHpBSNIJ7jgmMpIVFBDX4lW2b8LkEPkv4Az236LDnB3eq5h
	Hg4sb0Oc2QDb5zeMrp5PSTApLmobl4PclJFbv3QXAVe92hnurtyDuNo/V2HM5fCY+oDdfu3zrSb
	2LFGF7Ok8Uftj6ynulG7A1uaGpp7uwhndcmX3OprAiu/nBwwQZDJbJsluTZarWHiW8L/wO1AHE6
	888nFFZ4mPtkbiTOAx/QUmT69YzqA1Fl4omwlcuQgJ0URMHA5ajW3vjgN6de7iKReo3Kk8FCSOA
	lgQgBYibjOoIYeXfIjMmp8L2BgGIAKBzTCRfnqbX3v/v0Ehmzyfu23BIQ5cyVrFKq4oKFsjHLn7
	+Hjpz86BfZmsbz8evqPp9gfTHgx+qmICDVX7Ei47aKrQyDQsthGPkgteasKhfo/fKdQclynUBG3
	RaxKalRCsQ0CW7KFoHb78TRqZUPMr7SSXidKRprNr9wF+OqpXEjLBEjZgZPFQ++OR2TWdwLwIoO
	BqfiwDKUTwhrbca2oFbOSOh6ubc+j2lsnOBZNSn1g0lD7+qulCd1RXlolZ/w9zTSFF7YKI6dvr4
	TSpneX0Rp8hCdHxtzUCsjopGrbz7OzTCQGhW7ZtuLFLxZ5Y3qUhLc5R9KeZRhKbvuvzyC3rmwIr
	8s4Vmh++ejQ==
X-Received: by 2002:a17:906:369b:b0:c46:ba33:1f0a with SMTP id a640c23a62f3a-c513ab2d54amr2010830066b.31.1796038948353;
        Mon, 30 Nov 2026 03:42:28 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:27 -0800 (PST)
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
Subject: [PATCH v9 08/13] drm/tegra: output: Make panel parsing configurable
Date: Mon, 30 Nov 2026 13:41:49 +0200
Message-ID: <20261130114155.72920-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

The tegra_output_probe() function performs panel parsing unconditionally,
even for devices that do not require it or that handle panel parsing on
their own (like DSI).

This causes devices with dual DSI panels to fail, because they rely on the
OF graph to find the secondary DSI controller, whereas
tegra_output_probe() treats this port as a direct connection to the panel.
An example of such a device is the Xiaomi Mi Pad. Make panel parsing
configurable.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/drm.h    |  2 +-
 drivers/gpu/drm/tegra/dsi.c    |  2 +-
 drivers/gpu/drm/tegra/hdmi.c   |  2 +-
 drivers/gpu/drm/tegra/output.c | 52 ++++++++++++++++++----------------
 drivers/gpu/drm/tegra/rgb.c    |  2 +-
 drivers/gpu/drm/tegra/sor.c    |  2 +-
 6 files changed, 32 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/tegra/drm.h b/drivers/gpu/drm/tegra/drm.h
index bc720ae8d95e1..e53fe68161cb8 100644
--- a/drivers/gpu/drm/tegra/drm.h
+++ b/drivers/gpu/drm/tegra/drm.h
@@ -156,7 +156,7 @@ static inline struct tegra_output *connector_to_output(struct drm_connector *c)
 }
 
 /* from output.c */
-int tegra_output_probe(struct tegra_output *output);
+int tegra_output_probe(struct tegra_output *output, bool get_panel);
 void tegra_output_remove(struct tegra_output *output);
 int tegra_output_init(struct drm_device *drm, struct tegra_output *output);
 void tegra_output_exit(struct tegra_output *output);
diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index b5806a53e75ac..6d6adc485e51e 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -1617,7 +1617,7 @@ static int tegra_dsi_probe(struct platform_device *pdev)
 	if (err < 0)
 		return err;
 
-	err = tegra_output_probe(&dsi->output);
+	err = tegra_output_probe(&dsi->output, false);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index 3a94968bd983a..e8c4347f09e69 100644
--- a/drivers/gpu/drm/tegra/hdmi.c
+++ b/drivers/gpu/drm/tegra/hdmi.c
@@ -1855,7 +1855,7 @@ static int tegra_hdmi_probe(struct platform_device *pdev)
 
 	hdmi->output.dev = &pdev->dev;
 
-	err = tegra_output_probe(&hdmi->output);
+	err = tegra_output_probe(&hdmi->output, true);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/output.c b/drivers/gpu/drm/tegra/output.c
index eebf0ec0eea0a..d7d7f6ce0a8c3 100644
--- a/drivers/gpu/drm/tegra/output.c
+++ b/drivers/gpu/drm/tegra/output.c
@@ -93,7 +93,7 @@ static irqreturn_t hpd_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-int tegra_output_probe(struct tegra_output *output)
+int tegra_output_probe(struct tegra_output *output, bool get_panel)
 {
 	struct device_node *ddc, *panel;
 	const void *edid;
@@ -103,31 +103,33 @@ int tegra_output_probe(struct tegra_output *output)
 	if (!output->of_node)
 		output->of_node = output->dev->of_node;
 
-	err = drm_of_find_panel_or_bridge(output->of_node, -1, -1,
-					  &output->panel, &output->bridge);
-	if (err && err != -ENODEV)
-		return err;
-
-	panel = of_parse_phandle(output->of_node, "nvidia,panel", 0);
-	if (panel) {
-		/*
-		 * Don't mix nvidia,panel phandle with the graph in a
-		 * device-tree.
-		 */
-		WARN_ON(output->panel || output->bridge);
-
-		if (output->panel) {
-			drm_panel_put(output->panel);
-			output->panel = NULL;
-		}
-
-		output->panel = of_drm_find_panel(panel);
-		of_node_put(panel);
-
-		if (IS_ERR(output->panel)) {
-			err = PTR_ERR(output->panel);
-			output->panel = NULL;
+	if (get_panel) {
+		err = drm_of_find_panel_or_bridge(output->of_node, -1, -1,
+						  &output->panel, &output->bridge);
+		if (err && err != -ENODEV)
 			return err;
+
+		panel = of_parse_phandle(output->of_node, "nvidia,panel", 0);
+		if (panel) {
+			/*
+			 * Don't mix nvidia,panel phandle with the graph in a
+			 * device-tree.
+			 */
+			WARN_ON(output->panel || output->bridge);
+
+			if (output->panel) {
+				drm_panel_put(output->panel);
+				output->panel = NULL;
+			}
+
+			output->panel = of_drm_find_panel(panel);
+			of_node_put(panel);
+
+			if (IS_ERR(output->panel)) {
+				err = PTR_ERR(output->panel);
+				output->panel = NULL;
+				return err;
+			}
 		}
 	}
 
diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index 40a02cf5939aa..227a178f761bd 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -236,7 +236,7 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	rgb->output.of_node = np;
 	rgb->dc = dc;
 
-	err = tegra_output_probe(&rgb->output);
+	err = tegra_output_probe(&rgb->output, true);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
index 061c5dbb738be..ebac9068b670f 100644
--- a/drivers/gpu/drm/tegra/sor.c
+++ b/drivers/gpu/drm/tegra/sor.c
@@ -3803,7 +3803,7 @@ static int tegra_sor_probe(struct platform_device *pdev)
 	if (err < 0)
 		goto put_aux;
 
-	err = tegra_output_probe(&sor->output);
+	err = tegra_output_probe(&sor->output, true);
 	if (err < 0) {
 		dev_err_probe(&pdev->dev, err, "failed to probe output\n");
 		goto put_aux;
-- 
2.53.0

