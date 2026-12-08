Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733727;
	b=4mXu9XjMLTagNEkJbSlQuTnEo/KprihSySOhxC01DNDeLpwtIkqGzWlvqQ0lgl4ZPhlD
	 5zMgTtsQl5AF0nZzLmojZI+TrgkjGK3Iux1o5QpdvCBDpD9KFpoIkTHUtrp+7uZVffUS3
	 9Tymww1CxOpuRk/ppcGBJmr9Tgcf0Vn2OlCggUlhBl68d26fQOlg3MkayF7Y+TVYF7wAl
	 q6oGChO5+c7zzvVT11MzhWyF7kEUD6sNpiHczDDMThD0AeU5gp21GJloaep+aFPcfE7uk
	 rG2kZiQKo7nEziUEUo6HzvuIx3wHuSkwJUdlDtA6b0e9xDDacgIAVRmHrQjpKXrAXTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UTWj6XFP9mjOuyS06F5IXi53TyAmQSBkpodGbfD1JWA=;
	b=fDSbJRcTAngzEFyGhp33EV9n+lUt67N0t6PAj/GzO1CwGTI0xo1sDYOY+hDccbT1FMIK
	 iynowAKb9C1s/V9MQOyBeRWhHI9Kdtk+4skcbwc8uwjD4Nf4dqpp1BKa1W8EkYc7a/JDS
	 T/3rMnVdJxqfj8mzzlpwwu3u+hXs2EI9VGr7fW9zFicaLuMMUke66UK3Lyd9pTz4K0Y0+
	 ZAy9TQQmg/NOV0eeSiMQRmoAxKRMzSoQRAqYrZxB0+RXbGmAUyPIBpTThf35NjZIrstlb
	 1de6ANUaecTzoLJwfSNQ2ZS2xuw2/KfG2Bb7hy6hDeO2Kt9XzxAU3LeMYxvaUTtfB6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvUZ+4v9;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70696606A68B
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 12:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70696606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvUZ+4v9
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c554563b826so165936766b.1
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 04:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733726; x=1797338526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTWj6XFP9mjOuyS06F5IXi53TyAmQSBkpodGbfD1JWA=;
        b=EvUZ+4v9bW3Jq1bc6Ww1d0/OH4OViluF03E+I6RLW27zih/OMQdoCURSEATEywxdRG
         Iz52em7GcnpZQ+kWSTrGYxXLNzNIcjhYrrXFlLC/INtGfVsQMqaAlPat7dYC/8uEKwch
         UFiiIQH0WxkuJvjXQ9VsUZgjUUKqj2clsu3WKC8O/z47oszztk30YANmPLoYnhvj7C/W
         AK5zuUM7WSfzuqqpi8XYfTF7OgL95owGCfnG7nTFfbGgPrnl/11A51TFqCw+i6j+ml8n
         gUnc21dZCg5QopjrkjRNNqeqL7KRBHkOMP0LahTirPRVMQYJFktPQJC8yhWFMFkaK7pq
         q4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733726; x=1797338526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UTWj6XFP9mjOuyS06F5IXi53TyAmQSBkpodGbfD1JWA=;
        b=hPDwjGp8cSLF7dXf6N827RRJS7zgJoZDKut6cAwHvDpRdViB5PqBZe8NF0BSOGqG2A
         B1ZVozirPs82U7eUXklq7KBttLrQQSIbYVHJwgl+SzlsAsGWZRVAVmQ8hcY1YVryUlT3
         uyDzGM7g9efdEkkWcT3EFiz6CwVpxQeeJDMoZHtbbU5LblekPyBtO2vQPyXwaRuQ77dT
         mr9PHTWgMmaMV9unLyP852yP4AP8XGFLqFui9hYsdTXp8o6TwC3xOXQH76dJC3xNZSAH
         N8uilNAifZrb1EVzwNfDDj6UuR7dCdvgAbUSQauU78tJmF3nmUqkmFqoAlIzhWUpIn+0
         9gLQ==
X-Forwarded-Encrypted: i=1; AL+hErEtz87sTG6QA6fuj4YzK3iKRzV7t43G9Oai/BHvD2ont8cRDrmDemso7OQMQVHSNRrxBGOsNk5Qnbl3qw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/rG++4+HE0FfL64F2tUAxWeHzm3UgUAAzCgDhu+7EeaDeMsHEn
	J4xh8dAQ1iQTBZuR2LbXvZXyoaNuJC3oOSamd1QJmNKPjA//RnduVJMy
X-Gm-Gg: AZFdTZezBfApK++ieJa+E4siSNsN50IwkJLBiH5bTLxOdX9kAMAA/3phhEeI2+6va10
	SkwtLQkHEceD2z5VoEYqRipZvvLdbNdStlmaV5NlzCrN7N/wG3m8k8k7bl/Tk5kBdDox4TfT0xp
	UgydIZ6p3uEx+Y4aQUeD3eeF41210Lc0aTLUPlqlK1/depaoNwzzhQgMfjCtIKsdZonYoaNwqQK
	84aoMz5ivQ3WspgsHxFKeUvE97qN4qbc7QNLSj3Sv7eBLPVryUSQG2XihmqL109VTvp6lntuHSQ
	liYzo7r6ufqJBOmohCKHLK5rb6BNWZ9gA6jASafuYyVMQ/Ler3Gqzaq301qRvgS9kMcBPQ81UCN
	9j/C5c5oH+ts9upygKQliZGaOC1cO9yqUii032ThVSoH4MZG9twHcxApA0Y1ojR4kFjzSIl8uho
	Y+pDsAqG1PL0pjh+eHGuGZaXVfVPfgD6NHjufKPCk5Mh84qmSCvlCnMlKW4cmhL9WDpc28m1g7K
	k+n/AQdx8JFEZFQIqEPnHyVxkJpBrCpXvhaNA1iR5ETOLzwldzdNE6dvuUVPPZ6FjRvgV/6VX+r
	XSmfjcXehP4u8OCY1n5ZiATLWGoN+gw8CcXBD1R3XMv/PDBP/yrJk953H2fhplLOpyjSkfLqYh4
	5s0pAVRZdEA==
X-Received: by 2002:a17:907:944e:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c5576f7b4f7mr185740766b.10.1796733725413;
        Tue, 08 Dec 2026 04:42:05 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:42:04 -0800 (PST)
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
Subject: [PATCH v10 10/12] drm/tegra: rgb: Parameterize configuration based on bus flags
Date: Tue,  8 Dec 2026 14:41:39 +0200
Message-ID: <20261208124141.181932-11-clamor95@gmail.com>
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

Parameterize configuration based on bus flags passed from the bridge or
panel. The supported flags now include pixel clock polarity and display
enable (DE) polarity. In addition, add bus-flag state checks and
fallbacks if the next bridge does not provide any.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 49 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index d48d498068ac8..c6babfcf640ff 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/media-bus-format.h>
 #include <linux/of.h>
 
 #include <drm/drm_atomic_helper.h>
@@ -106,6 +107,7 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
@@ -117,12 +119,20 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/* Get but flags from the bridge state. */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+	else
+		bus_flags = DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			    DRM_BUS_FLAG_DE_HIGH;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
 
-	/* configure H- and V-sync signal polarities */
+	/* configure H- and V-sync and pixel clock signal polarities */
 	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
 
 	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
@@ -135,8 +145,23 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	else
 		value &= ~LVS_OUTPUT_POLARITY_LOW;
 
+	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
+		value |= PIN_VALUE_BIT(PIN_LSC0);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSC0);
+
 	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
 
+	/* configure DE signal polarities */
+	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
+		value |= PIN_VALUE_BIT(PIN_LSPI);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSPI);
+
+	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
+
 	/* XXX: parameterize? */
 	value = DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
 		DISP_ORDER_RED_BLUE;
@@ -163,10 +188,13 @@ tegra_rgb_encoder_atomic_check(struct drm_encoder *encoder,
 			       struct drm_connector_state *conn_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
+	struct drm_atomic_commit *state = conn_state->state;
 	struct tegra_dc *dc = to_tegra_dc(conn_state->crtc);
 	unsigned long pclk = crtc_state->mode.clock * 1000;
 	struct tegra_rgb *rgb = to_rgb(output);
+	struct drm_bridge_state *bridge_state;
 	unsigned int div;
+	u32 bus_flags;
 	int err;
 
 	/*
@@ -204,6 +232,25 @@ tegra_rgb_encoder_atomic_check(struct drm_encoder *encoder,
 		return err;
 	}
 
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+
+	bus_flags = bridge_state->input_bus_cfg.flags;
+	if (!bus_flags)
+		/* Set safe default bus flags if bridge does not specify any */
+		bus_flags = DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			    DRM_BUS_FLAG_DE_HIGH;
+
+	/* Default to DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			   DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE)))
+		bus_flags |= DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE;
+
+	/* Default to DRM_BUS_FLAG_DE_HIGH if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_DE_LOW)))
+		bus_flags |= DRM_BUS_FLAG_DE_HIGH;
+
+	bridge_state->input_bus_cfg.flags = bus_flags;
+
 	return err;
 }
 
-- 
2.53.0

