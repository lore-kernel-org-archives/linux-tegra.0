Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038952;
	b=jg9dX5FA1dJlsLg/qrqWyo2mFdYE9syNVi3+drR/rjmm1JvkzfrvvFK0pyu211hj1gX/
	 KCEP1NuhtoqyZATRib+OLtAu19reJkplAlBpt9z2XkcL7e7oVnZQKsvCHAKb9xeHUnWOX
	 FNF7VwO+UgIocKJu+iTJBpCmTjQvHRFzA7gbjJ3l153NJLyOg+noq/kwGDszbiNXpRpc/
	 h1RqB4fGAqVIjO89hDL5+yPO6aLPH6/Sxed583Nu11EYRPZeEr4U1nKpfCkVPdYcuTmsk
	 5C/WRbGg3PjBqzW4L9stLgclx3NIIsPD+WoOvaPWN4qzMkWkC8LNn5/idLBkxGrS8FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8feT0imZ8+otS4XWUoQmTqgaBkPkOVMxXON0qHwgEuc=;
	b=VCTSPwlgX5q84dBSNQE0ig8ze4uML8LV35PNqzLPjw59Tx0QjA4tiRcvQGHB95GYFwgW
	 ABuI6OGZ5xHuqcapg0wtDL5X+/XixWkyQAFnt4sZNsOuC/C9XJc33ZXwhLdvt9LeTUBSv
	 +cjxa3QDNKTRdJyerYB5KdKa3/1Lx38r391E0KcjH6p1NKLOaTKavv0uBrS0jg2nLVyvk
	 fStWHxmCeAOhFGCeVEQgCEzenN8FcD4GUdO3WtXkcjqY6IfStMLjO4bEr3+IP9f3gIFpC
	 BOuXWOTShTuWaN2kL7vwSOBcqOD502PBDOLaQv7AY+X+TwRyc584HZd2wJoSC2+Z4Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wxI6S/gT";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBBB606A6AD
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBBB606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxI6S/gT
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51d158acc6so467539866b.0
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 03:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038950; x=1796643750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8feT0imZ8+otS4XWUoQmTqgaBkPkOVMxXON0qHwgEuc=;
        b=wxI6S/gTJx/NFtccErFJlr6ONyhcTWWnGsjyetMcyGs2MZWtgNiotYMqYSEqNkAs4/
         2KQ0sC3Z30rAuJ/CIFPtIq0WWeVvDbOnsmCTFp6z2Qsbg8WN/7P17f33li2Up6Dp+1P3
         h4qdaRwD1yY89jC+ojANWcz/JRB2oDgsBXNTP56GV0lxvs3lHtFNohYsgjOmcXEBS0Ql
         U2NZqV12hEi0Hq9FPyrxJIv6Boyj6XX6zqhMzmrfiXW7A1pH1kEo4t53Mek+oV60b38y
         tD+vb+JYzyIcRdsMgAFa9YhdqgHdXBr+Ra8gf+zbgRJfBCCAEWYU33FV6clzlGsVTZHj
         6Kgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038950; x=1796643750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8feT0imZ8+otS4XWUoQmTqgaBkPkOVMxXON0qHwgEuc=;
        b=qoQ+sQqdojfCqHTmyHGQqyxtjAGzOsOrOt+ydBWB2504UVv6TFnVa8fuU20N1NuvxF
         KNWhC37brx5Li+O8T2MMH+5FzmZv1hvnmDxMukQ/Hhchx6q1Utp4hD4xMm2uEUahVfDh
         m7VnK85GSz/TDbD4FeLzMmMD6N6A1jKs9NhIesrUyDHu196JbqEF7bGmakrIBVXMckhs
         nt7JN1AqCjRvj5KYv7j87rOAy7P+c2mJwPtYXgle1qo4F5svCEOhUdwj7nlfbxreSP/J
         Yax7GW9NBNeWy2xGXlGeoXYTAcRlppbfBhbIf3x0TdCp5ZYq6VJcFbEF7z4LlVwjgDEU
         CUFw==
X-Forwarded-Encrypted: i=1; AL+hErHTJWIf5FNNwBq9Y20PJ9ZA440HbTsBS8rBJQtdgOp7v5avJKql7hoLzxn9FgjvkZASEi4dZihVhmcg/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9wkIbbkWkpebqe3f/1VL7xJa51/2RRuuNKgmKyC2Stpyd6kyvU
	VU/MrxhozWRQ6hIOramtLQ9E8yVSR8ZzAAeWXgT6lCqraO7lsHo5p8cm
X-Gm-Gg: AZFdTZddb9bkmDqxhX6cRAlyvbHk8GhheTPtJ7LMNXTMomGXbFqgKSmEP5Wtfaev8Dm
	5xIDxXmNHYorw4ThWMP+Mnf7kuzQ5VqRJ2X6OUOveWEoALFTGghuQ1Oapo5akDPd1iq4l9xHYvR
	crBj8iv/6yJoIW6qZqEBW4WePuzNFXo9DSPD6ItyzHVTj3+bsTm8za2/2Um/6FYCGCxVdkCn/LP
	tZlduPkKmlPYolkkmjLActkW9Sh2//yMbD4Kb5fGj2P+7DNw/WyaoH5omv3fqaXUpC6XyISTkXJ
	nyYHxT+h8pUzqvXPtzxD9LeIUM1noFmBRwzg+N+zSybXDDuVrqaHsvCpnPPU5RJnI3qH5dWkA8c
	Bl2GOxef8UuAbO4PRDnakpP6EjuqPhRIyMeMK0+IscgiQilTuyg9fS5Ok+p1WPzy+hdENVSr+4A
	Wxoibss8lK/n2SuBD/xVQuBtZNiHiRXP4Sz8CeRdEp+xG3tIgS4joLYRoCLJ90co3bYKLkGGpdg
	cmIrNQsaRJyFVGd1zRL1Zz0B/gIT/7ZGRlYascMbyVrdoA3kCeYNtTekbIpQba2UrwvrW4fpuys
	G04n3gvDvZWuLnL/0Bse81DnxspR/J4PLKqRP+y+/l2SFt1MvkNNk5o8+goYVXK7WiiNXOuijow
	d4lSFbC0bzw==
X-Received: by 2002:a17:906:da0b:b0:c42:2d07:4c38 with SMTP id a640c23a62f3a-c513a85f70amr2076349066b.26.1796038949767;
        Mon, 30 Nov 2026 03:42:29 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:29 -0800 (PST)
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
Subject: [PATCH v9 09/13] drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
Date: Mon, 30 Nov 2026 13:41:50 +0200
Message-ID: <20261130114155.72920-10-clamor95@gmail.com>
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

Switch to using the atomic versions of the enable() and disable()
operations.

This is required for RGB to acquire the next bridge state via atomic state
access, which is not possible with the non-atomic functions. DSI, HDMI,
and SOR are also converted for consistency.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/dsi.c  | 55 +++++++++++++++++++++++---------
 drivers/gpu/drm/tegra/hdmi.c | 31 ++++++++++++++----
 drivers/gpu/drm/tegra/rgb.c  | 23 +++++++++----
 drivers/gpu/drm/tegra/sor.c  | 62 ++++++++++++++++++++++++++----------
 4 files changed, 127 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index 6d6adc485e51e..dd3fc09f57487 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -108,9 +108,16 @@ static inline struct tegra_dsi *to_dsi(struct tegra_output *output)
 	return container_of(output, struct tegra_dsi, output);
 }
 
-static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi *dsi)
+static struct tegra_dsi_state *
+tegra_dsi_get_state(struct tegra_dsi *dsi, struct drm_atomic_commit *state)
 {
-	return to_dsi_state(dsi->output.connector.state);
+	struct drm_connector_state *conn_state;
+
+	conn_state = drm_atomic_get_new_connector_state(state, &dsi->output.connector);
+	if (!conn_state)
+		return NULL;
+
+	return to_dsi_state(conn_state);
 }
 
 static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned int offset)
@@ -486,7 +493,8 @@ static unsigned int tegra_dsi_get_lanes(struct tegra_dsi *dsi)
 }
 
 static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
-				const struct drm_display_mode *mode)
+				const struct drm_display_mode *mode,
+				struct drm_atomic_commit *comm_state)
 {
 	unsigned int hact, hsw, hbp, hfp, i, mul, div;
 	struct tegra_dsi_state *state;
@@ -495,9 +503,9 @@ static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
 
 	/* XXX: pass in state into this function? */
 	if (dsi->master)
-		state = tegra_dsi_get_state(dsi->master);
+		state = tegra_dsi_get_state(dsi->master, comm_state);
 	else
-		state = tegra_dsi_get_state(dsi);
+		state = tegra_dsi_get_state(dsi, comm_state);
 
 	mul = state->mul;
 	div = state->div;
@@ -620,7 +628,7 @@ static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
 	tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
 
 	if (dsi->slave) {
-		tegra_dsi_configure(dsi->slave, pipe, mode);
+		tegra_dsi_configure(dsi->slave, pipe, mode, comm_state);
 
 		/*
 		 * TODO: Support modes other than symmetrical left-right
@@ -855,14 +863,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi *dsi)
 		dev_err(dsi->dev, "failed to suspend: %d\n", err);
 }
 
-static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
+static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_dsi *dsi = to_dsi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	if (output->panel)
 		drm_panel_disable(output->panel);
 
@@ -919,16 +934,26 @@ static int tegra_dsi_prepare(struct tegra_dsi *dsi)
 	return 0;
 }
 
-static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
+static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
+				     struct drm_atomic_commit *comm_state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_dsi *dsi = to_dsi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_dsi_state *state;
+	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
+
 	err = tegra_dsi_prepare(dsi);
 	if (err < 0) {
 		dev_err(dsi->dev, "failed to prepare: %d\n", err);
@@ -944,7 +969,7 @@ static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
 	if (value & DSI_POWER_CONTROL_ENABLE)
 		tegra_dsi_disable(dsi);
 
-	state = tegra_dsi_get_state(dsi);
+	state = tegra_dsi_get_state(dsi, comm_state);
 
 	tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
 
@@ -957,7 +982,7 @@ static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
 	if (output->panel)
 		drm_panel_prepare(output->panel);
 
-	tegra_dsi_configure(dsi, dc->pipe, mode);
+	tegra_dsi_configure(dsi, dc->pipe, mode, comm_state);
 
 	/* enable display controller */
 	value = tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
@@ -1059,8 +1084,8 @@ static const struct drm_encoder_funcs tegra_dsi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs tegra_dsi_encoder_helper_funcs = {
-	.disable = tegra_dsi_encoder_disable,
-	.enable = tegra_dsi_encoder_enable,
+	.atomic_disable = tegra_dsi_encoder_disable,
+	.atomic_enable = tegra_dsi_encoder_enable,
 	.atomic_check = tegra_dsi_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index e8c4347f09e69..f7705ccba3d59 100644
--- a/drivers/gpu/drm/tegra/hdmi.c
+++ b/drivers/gpu/drm/tegra/hdmi.c
@@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs = {
 	.mode_valid = tegra_hdmi_connector_mode_valid,
 };
 
-static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
+static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
+				       struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_hdmi *hdmi = to_hdmi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	tegra_hdmi_audio_lock(hdmi);
 
 	/*
@@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
 		dev_err(hdmi->dev, "failed to suspend: %d\n", err);
 }
 
-static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
+static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *comm_state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_hdmi *hdmi = to_hdmi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
 	unsigned int pulse_start, div82;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	int retries = 1000;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
+
 	err = host1x_client_resume(&hdmi->client);
 	if (err < 0) {
 		dev_err(hdmi->dev, "failed to resume: %d\n", err);
@@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_encoder *encoder,
 }
 
 static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_helper_funcs = {
-	.disable = tegra_hdmi_encoder_disable,
-	.enable = tegra_hdmi_encoder_enable,
+	.atomic_disable = tegra_hdmi_encoder_disable,
+	.atomic_enable = tegra_hdmi_encoder_enable,
 	.atomic_check = tegra_hdmi_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index 227a178f761bd..d48d498068ac8 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *dc,
 		tegra_dc_writel(dc, table[i].value, table[i].offset);
 }
 
-static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
+static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
@@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
 	tegra_dc_commit(rgb->dc);
 }
 
-static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
+static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
+				     struct drm_atomic_commit *state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
-	u32 value;
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
+	u32 bus_flags, value;
+
+	/* Get mode flags */
+	connector = drm_atomic_get_new_connector_for_encoder(state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
 
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
@@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs tegra_rgb_encoder_helper_funcs = {
-	.disable = tegra_rgb_encoder_disable,
-	.enable = tegra_rgb_encoder_enable,
+	.atomic_disable = tegra_rgb_encoder_disable,
+	.atomic_enable = tegra_rgb_encoder_enable,
 	.atomic_check = tegra_rgb_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
index ebac9068b670f..754c323f81fc5 100644
--- a/drivers/gpu/drm/tegra/sor.c
+++ b/drivers/gpu/drm/tegra/sor.c
@@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct tegra_sor *sor)
 	}
 }
 
-static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
+static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
+				   struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	tegra_sor_audio_unprepare(sor);
 	tegra_sor_hdmi_scdc_stop(sor);
 
@@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
 	host1x_client_suspend(&sor->client);
 }
 
-static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
+static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
+				  struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
 	unsigned int h_ref_to_sync = 1, pulse_start, max_ac;
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor_hdmi_settings *settings;
+	struct drm_connector_state *conn_state;
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_sor_state *state;
 	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	unsigned long rate, pclk;
 	unsigned int div, i;
 	u32 value;
 	int err;
 
-	state = to_sor_state(output->connector.state);
-	mode = &encoder->crtc->state->adjusted_mode;
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	state = to_sor_state(conn_state);
+	mode = &crtc_state->adjusted_mode;
 	pclk = mode->clock * 1000;
 
 	err = host1x_client_resume(&sor->client);
@@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
 }
 
 static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers = {
-	.disable = tegra_sor_hdmi_disable,
-	.enable = tegra_sor_hdmi_enable,
+	.atomic_disable = tegra_sor_hdmi_disable,
+	.atomic_enable = tegra_sor_hdmi_enable,
 	.atomic_check = tegra_sor_encoder_atomic_check,
 };
 
-static void tegra_sor_dp_disable(struct drm_encoder *encoder)
+static void tegra_sor_dp_disable(struct drm_encoder *encoder,
+				 struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	if (output->panel)
 		drm_panel_disable(output->panel);
 
@@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_encoder *encoder)
 	host1x_client_suspend(&sor->client);
 }
 
-static void tegra_sor_dp_enable(struct drm_encoder *encoder)
+static void tegra_sor_dp_enable(struct drm_encoder *encoder,
+				struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_sor_config config;
 	struct tegra_sor_state *state;
 	struct drm_display_mode *mode;
 	struct drm_display_info *info;
+	struct tegra_dc *dc;
 	unsigned int i;
 	u32 value;
 	int err;
 
-	state = to_sor_state(output->connector.state);
-	mode = &encoder->crtc->state->adjusted_mode;
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	state = to_sor_state(conn_state);
+	mode = &crtc_state->adjusted_mode;
 	info = &output->connector.display_info;
 
 	err = host1x_client_resume(&sor->client);
@@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_encoder *encoder)
 }
 
 static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers = {
-	.disable = tegra_sor_dp_disable,
-	.enable = tegra_sor_dp_enable,
+	.atomic_disable = tegra_sor_dp_disable,
+	.atomic_enable = tegra_sor_dp_enable,
 	.atomic_check = tegra_sor_encoder_atomic_check,
 };
 
-- 
2.53.0

