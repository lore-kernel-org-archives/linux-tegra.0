Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611165;
	b=0LtTlR/E+7NND8i3iLfTT+EOcoegnlT+IbP/GOAImfwXct4ui3BsVnDkmQEbD4iOYnne
	 Rcpv8zc+kOML3FbDgkScue6uNKVpyG1lQfEdgyrxGucwxzIS0chr/NuUmYc2MFSUZ/j/m
	 e/4vOpSE7juim/eXVHTjToEEp7XbF42aPAIRVI0P4hnpiNqDFgivyYOHyzO65ZjrvYtsW
	 Y3pax5ZmG/IQQHVn9/sfsbFkKBEj41n3XiY+K7Zuz8c4GuznfeJM78Sc1dmPR0pxTgLw5
	 s7DtDgthCpOxhH6rSSu2BQfoMZQMKo+caLnwoowPk9h0pV39UU3etqk/UVBgyewjtlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HU0dbY3y/QpUUK+fGkzK/LMiPmOnktjvDG584yTwBog=;
	b=4nzHBnf9mb7l37clN9LSS6RC7qhRvB5P6I/HbjrbT3JT5uc0wAaIVxWIxncZ/jayEYqF
	 5hMpfYIVre7FYVbnUo/+YS8aLjFWsmWiZV2od1hLOrP9v2NKrdu3x/MEVJQU82HAuCsuP
	 cU40ygPYLaf62Vn58ovWxVBizxKnTr93hzNWT1B6EId0k4Oqsfwr4YjdLRqTsZYekhuL3
	 cKNLvBP9YKUcV9v3UtGJ+YHMbbcI7W8KqWhZT/4x3K+RN+CVt0R6pyt0e+nOk+Uz8+gUX
	 p2IH1Iw1UCYxVu+QBQBBNozhIo0GtiPRUfeml4F5bAfpOvAc4F13WTPD61/6l8XLwFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRh5lPFB;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FD7606A6AF
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9FD7606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRh5lPFB
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso20110631fa.0
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611162; x=1798215962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HU0dbY3y/QpUUK+fGkzK/LMiPmOnktjvDG584yTwBog=;
        b=ZRh5lPFBux108wgHkijNGoJCUTY9TDhCK9qYvW8z3mEsXf32Avc5VehPUkn3oIiy9B
         W5zMb+d+0Q/TQd57+6Fszk4LlpHaoJZWdc+YrcDEdxENqhplpmgv4VclxL/HooQnBlzl
         4lqwGHrhKCV8Z3w5wSJMXdjnnfL2G1K5rq3zn6PuK/m9WjXAyu5/NIEAjJlSvNiv0MAT
         fAzDNJS1ZhjzSINQEmYCO4w2GWNOWew74hqhftTjE+7Cl8+zfeXsG8nW1bVyOQ9AVQZm
         Uo3iFZ/LRNcczp83UqFMkY6TLzZZ0sBdczCKTPdvXCTFQJaGReVMAOzVXyMRcmZTvFz1
         oWFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611162; x=1798215962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HU0dbY3y/QpUUK+fGkzK/LMiPmOnktjvDG584yTwBog=;
        b=kqRU9jQZIo5lQvW4fGvmB+GO0O3hLnyN0xRaWydGjf0dti0ZLKrNxIW/N00WPN/1QK
         pGTMtQsH83Gh5KBC5LyZ4+A03X+TzfpBiEIBsqvA04K8EsWPR78TqTg/d7l0GmOvLb96
         1qw3xTNWfXtb/n1VoWOGE88TSOALVXPEUInQIOu4FE/0hACmiD6B/7s2WWRfCEQUFfq7
         98WyNV6Lb+ZG31Xcrees0fNYfz5KEa9qzo7AaUDjsJ+fA5gcVueCAm0j7dd5h9O7PTuj
         oM3E2vh8ZGagOI3rGoZh4W7NdQrGacViaGZYx7wXg/60Fosq8iMthBl/X1fgObswYFhu
         N8gw==
X-Forwarded-Encrypted: i=1; AL+hErHVBGwMPlwKKvJ2itfXvtdFv2QSnq+9Daxx1/FWUrxhNrxBAvUv6ygGOLJUNEx9v1mXalDfCMU260pIzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEvRkSNgcb0J6XG9BKetIpmLEzZllYB5lHiNC3X5VxORy4nM0qi
	nHbY4y0z51IanuR1ENpdbjashLCUN8EDXX+aCfmYZAmfruzCPI10/v66
X-Gm-Gg: AZFdTZfhdPNQ8Zj5GCH2Gtb0BeS97PN3dt2W4fsMbFCi4NNWwYFZnmW3TdU5wtSvZkL
	VkqUJYQo4H7gzFne0K4a74WYfOkxax7O0ufNiF46OH73gTXqqLp3XKrjtbG2cWgPHngAOOF9wMx
	lLA8Ti74l688jH3U8IivG4eHIfA2U34JcaLgBWScWROH0UV0NZYbGZ6f/jQhWRy5ERRl+tKNnHf
	52LwXEgz1wGiPG5RxwqCwaHrH7Nq9c3gZmN5XO/0E5t8dj7jN0M0jp3ykFNK1ULmrFOifpvXwRI
	nB22WFG/wU71xo9UXSW03q6D/a+MnuLT+t1xqvkfygz4eE7Gqd0JVoSHH57OCNRfaEl8DaO40uw
	fXMgSnCHvR3AQ4Z+Tw7BNsZhghhEIbrtW5cl46C1bS+422vjs5RWksvnwcIAANSy2FS16OyBNPL
	d9zZ5X+PMJAEjN/+aE1/ZL7lTKuUsdpeObQ5er7RRKDf4Ez14jI81tK48AncM/3hL/ymJFMKX8W
	rwzcIisph9EsJodmrllunVMT0bz59stBzxuII9A3ql8z7EpsABMe++2SuYdhogKPnEZNykGRNPR
	1tpQEYevxdLnO7iZ9CarFdGEKy1s6Wi5NoMJI3WfRGE9pK6fm7ycjrBYjZReehagFgwMXlBcFEF
	AkXpFIuuHf9XXDNxUqsUqNIiGVSQmBr0=
X-Received: by 2002:a05:651c:a14e:b0:3b0:1749:a499 with SMTP id 38308e7fff4ca-3bba5215077mr13636281fa.11.1797611161778;
        Fri, 18 Dec 2026 08:26:01 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:59 -0800 (PST)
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
Subject: [PATCH v12 10/13] drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
Date: Fri, 18 Dec 2026 18:25:04 +0200
Message-ID: <20261218162507.144870-11-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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
 drivers/gpu/drm/tegra/dsi.c  | 52 +++++++++++++++++-------------
 drivers/gpu/drm/tegra/hdmi.c | 31 ++++++++++++++----
 drivers/gpu/drm/tegra/rgb.c  | 21 +++++++++---
 drivers/gpu/drm/tegra/sor.c  | 62 ++++++++++++++++++++++++++----------
 4 files changed, 115 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index 6d6adc485e51e..94406151ea2cd 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -108,11 +108,6 @@ static inline struct tegra_dsi *to_dsi(struct tegra_output *output)
 	return container_of(output, struct tegra_dsi, output);
 }
 
-static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi *dsi)
-{
-	return to_dsi_state(dsi->output.connector.state);
-}
-
 static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned int offset)
 {
 	u32 value = readl(dsi->regs + (offset << 2));
@@ -486,19 +481,13 @@ static unsigned int tegra_dsi_get_lanes(struct tegra_dsi *dsi)
 }
 
 static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
-				const struct drm_display_mode *mode)
+				const struct drm_display_mode *mode,
+				struct tegra_dsi_state *state)
 {
 	unsigned int hact, hsw, hbp, hfp, i, mul, div;
-	struct tegra_dsi_state *state;
 	const u32 *pkt_seq;
 	u32 value;
 
-	/* XXX: pass in state into this function? */
-	if (dsi->master)
-		state = tegra_dsi_get_state(dsi->master);
-	else
-		state = tegra_dsi_get_state(dsi);
-
 	mul = state->mul;
 	div = state->div;
 
@@ -620,7 +609,7 @@ static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
 	tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
 
 	if (dsi->slave) {
-		tegra_dsi_configure(dsi->slave, pipe, mode);
+		tegra_dsi_configure(dsi->slave, pipe, mode, state);
 
 		/*
 		 * TODO: Support modes other than symmetrical left-right
@@ -855,14 +844,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi *dsi)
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
 
+	connector = drm_atomic_get_old_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_old_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	if (output->panel)
 		drm_panel_disable(output->panel);
 
@@ -919,16 +915,26 @@ static int tegra_dsi_prepare(struct tegra_dsi *dsi)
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
@@ -944,7 +950,7 @@ static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
 	if (value & DSI_POWER_CONTROL_ENABLE)
 		tegra_dsi_disable(dsi);
 
-	state = tegra_dsi_get_state(dsi);
+	state = to_dsi_state(conn_state);
 
 	tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
 
@@ -957,7 +963,7 @@ static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
 	if (output->panel)
 		drm_panel_prepare(output->panel);
 
-	tegra_dsi_configure(dsi, dc->pipe, mode);
+	tegra_dsi_configure(dsi, dc->pipe, mode, state);
 
 	/* enable display controller */
 	value = tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
@@ -1059,8 +1065,8 @@ static const struct drm_encoder_funcs tegra_dsi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs tegra_dsi_encoder_helper_funcs = {
-	.disable = tegra_dsi_encoder_disable,
-	.enable = tegra_dsi_encoder_enable,
+	.atomic_disable = tegra_dsi_encoder_disable,
+	.atomic_enable = tegra_dsi_encoder_enable,
 	.atomic_check = tegra_dsi_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index 28262526584e3..6ddf096d5930a 100644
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
 
+	connector = drm_atomic_get_old_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_old_connector_state(comm_state, connector);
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
index 227a178f761bd..aed9705dbf53c 100644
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
@@ -99,13 +100,23 @@ static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
 	tegra_dc_commit(rgb->dc);
 }
 
-static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
+static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
+				     struct drm_atomic_commit *state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
 	u32 value;
 
+	/* Get mode flags */
+	connector = drm_atomic_get_new_connector_for_encoder(state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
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
index ebac9068b670f..8a4d5e30ea286 100644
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
 
+	connector = drm_atomic_get_old_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_old_connector_state(comm_state, connector);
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
 
+	connector = drm_atomic_get_old_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_old_connector_state(comm_state, connector);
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

