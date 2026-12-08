Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733725;
	b=0vC00Vt9ickQnOsLNnToG/8TOHrualv82Ym5GvttLesn+HU/qSw3H4GLycszbVDDkM4S
	 uAiR+Wl4kGRvuCjmg/awZI7/0PygFFxjdDUWfcK5Z8XZf2lyfjp2fMiLJtqk4TFwsmo6C
	 Jvs2IMcAJaUgxXYKchf4ahkGoiOuBM5ynS11k9SWtrYL2tltTTCX6yqr4Uv4TS3gjH76F
	 qK1dI+mVjKuSmgYPSc9Jgb4CzPikOo4BrJql56yWCjRebAQNQFZtXhgf4Yzg6ZDZv4E0b
	 yoXbY2KxQdYciOgvtBcAS7ivq6V+vWMSRhVcDN/CGrC9umeZzjqPs7vMjhEXQ++xzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
	b=qR93PsbE5OiVmksdFFq8w+4WA9SF+IqLQs9ktxzSh0yTj7RmNKGgwM/oPCl1qfIkglS3
	 z5TpCaQqWNT7G1Foo7HJSDI3qmUVKpzQj0qGexHVGwxw3L+WQRJLeXYfJ6jAamhOuO+FD
	 hUklIwJLJWXmsL5/XIhNucn2TviZADaRy/0/ApbpSElqKjNcSEqgt/I5sii//IVKX4qa+
	 iZQgX9ujqJI/sRwqBs8n4t4lXi7SYuKWhXUhSXtAFDNW08jDnuQphMeEJIdB9+pExjf5n
	 yiQbg6WtCM3N3+QDkcfe2s/uxGg7b+/Gc3aPWEeq8Wt9MI5F/Wg8laRHzd1svGuB3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ylh6Gy5i;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EAF606A684
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 12:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EAF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ylh6Gy5i
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5587af3de8so66687366b.2
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 04:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733722; x=1797338522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
        b=Ylh6Gy5ijv5ulOtT+noV/iCe1TPoZgu9pEuimTb0uOJS0JArUlpdIsRSMrf/mNzRxq
         u1X8t7ntjY8ulgRJDqU+No5GpwiIZiGMcXokwfJnHZCsidpoPdchhuGUjI0U66yVJW76
         S3n/Rehh6ITNzsyaheOIIiUxpnBHsqBJlfyEe9PZYxuTJM0gbV+NnxiDYDAyj3J9IiXb
         Qq2i3+bNJeNv6s8l4zSFh+O4519w4sBk9OA6bCw2tM9o3lET+e/W4wPsGnpGNttvV7BS
         Smtyc/nJJofF+Hv5hDSz8RqMrAS2b/SNlIbnsUUQ67SH27g3krhUDqpuxJIT9DseIu3m
         9eyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733722; x=1797338522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
        b=iWA40hOBX4sxKzCmAOOilHwK8ODcK1QUAEinyVhXjTGLOzstad3KJfMKZGiZNmZdTt
         TKTH5oJYxNwXH6wJrC49osHqAEVCfmKS3PZogbNsZDIbw1fTPSMMw2H6td+gRpfUG+1x
         RrpDw5bkz4omBQ3XCGijGQ/MdgoD7uviqCqoRKjZklhJnPCGZjwyXaqk/MQZMDsmFgnX
         DhzDVnGfAK5Jz1rax4lQX4AmhMu4z+dEiEwSXAELtNi00sDVL9v89aMLEp3RkXhSl3iP
         4H0kqnF6bQYZ2XRhCFIi16m63HzGHNQTW1nOMdFcpWsQkmzsKHh2c95JoK08XsrCKpNw
         /3Kg==
X-Forwarded-Encrypted: i=1; AL+hErF6CM6paKalw8FQn/ecK4XgCZ2akhbt4txPbfdRO2CPA6NZRuqb8aYV4x5wCM2HV0JNvJ6GpIQBZzgMGg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8osHMhx+gjXc3YIZMcIhsnSuRgkZztzEpxDgJzOaB5wUco/IKB
	DZf7jAcnGLdf2qtRkQPQTplEPub8kdBB2djtcrUEMb/RNKzi4dPD9UjH
X-Gm-Gg: AZFdTZfHXonsBHZqkkTApn/lKu8413HXToy9r+VT8OVPChcQIU9RCg2o6bXLLGW5t5d
	sg1YksnL4cQaoIiuJtXcGsMMsOzcykK3R94mG81EOypoNxmDovwl2gYehWOoFRRZtzCJrUNYS0Q
	mLUua9ylBXeOhRBpSchNm1psVaLKbXSXyJzyn13GzlEoguS9plZ+fifW88qn0lXgZ+KfQszIOJ2
	e/L3cu+iCiLCyTflGmka+yuq0qw/HsseonMq8UlgKxIatNikPVa8lYdygqbbKE03l+nXcqRF+CA
	sSGXc9B8fkqH9RNZbjiTJkmCa7tFyHcWlWFkI2xXFXKdNapZFjs3Ui66OyJYj0HaLk99umBuf9e
	WsK44IGTtNiSDOPGk0sl445mKuhJgUKKb9gmemFN150WWhvAGgrsv5XfW+Wf/GAFe770uHtwpo6
	Eq4HAU8V7fasirCrxFgGpS9uM0DjqiqYmQr0Qa40gc+8v0L3YlZPGc+Iike7QrjAE4LHx53qBUT
	cPzD1BjyJOp9wYC7ZQ+YSHBlI+NuolEuGmNEdMBLAFP+ZdmlBs8DroSXWMntppFhjUysLNinxAA
	FbT3sDNszxl57A3qOOPxxJ3gmfmdRGzmXnwq1noaAP86BRtWC4Z6ULfFlxx49fd14KFTVxX1nsW
	IcA3rXDanKQ==
X-Received: by 2002:a17:907:ea5:b0:c52:611e:96cd with SMTP id a640c23a62f3a-c5262566997mr938731266b.23.1796733721978;
        Tue, 08 Dec 2026 04:42:01 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:42:00 -0800 (PST)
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
Subject: [PATCH v10 08/12] drm/tegra: output: Make panel parsing configurable
Date: Tue,  8 Dec 2026 14:41:37 +0200
Message-ID: <20261208124141.181932-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

