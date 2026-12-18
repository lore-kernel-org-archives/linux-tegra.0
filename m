Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611175;
	b=lygT48FGYJag0Jccfm94/Ra4VtncK14evmOCX7qL7c59nnzGUAS0dSxrjHpT4e6FJOGi
	 67wOgKqJ/ud/gkZBJ83Cv8xFt11ki43clTLGnHGNWynObpcDNtpqdT7efZE+7KSI1HtoT
	 Q1Da8IS/5pQwwLqUa0OfJWRsSspD1irGCWS5gaLkxrifZyp5J+10wQPBa4TgI/jyIPSfV
	 znbpsG90++Lj9p3O4K1/lBblIb4rLkkEOH23myIDtXzrR/14lNuWB0Ud7cpFu6lGmn6fp
	 CddZCmU2cGg12KswLycXmdPjx3egxTjoqqbgnkDenwgGfMrX8+1AkLZwe+2YNwlcasw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mtdtyixw8z6t/PAR6suS/69LVqNIm3kVPbmGGZFB1kE=;
	b=Tg+F7twqfM1OWwE3fwKR1yxQ6IHQlOanHXoQUzDphcNTx0SBvV0K8uouJ8evT6mlHjvT
	 DrhDWTstYtpxsHUN8pgnRldwSXSql3IyVw2amU9IXQpJlggG4cjZ+1RhoKFCCehWqsUdb
	 ou5BAcKMAAdMVB71ZwRHQkkE5xDVXLENhKLqsYjAha3+ZUntwYUhDLlA3dowD5xrDSihX
	 WOxOJ2RZJnPB8UKELfLx8+vWIyWDL19hKGNDaLL/ZOtpqYK66RqbtrFuowofhgGpUowOM
	 1/NAaBymvCO3RGW/Q3xylMhTOtX+lnHq8wSYVxz4yen+OVkX6cO91uOx9XRtSQjuBXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI4Y9279;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E04F606A334
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E04F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI4Y9279
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b049886bb1so16799851fa.2
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611170; x=1798215970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mtdtyixw8z6t/PAR6suS/69LVqNIm3kVPbmGGZFB1kE=;
        b=rI4Y9279kM5fbIGhvStxV6PO2+r071Z1RHEcQBA4OVy9KAq3TirnKZ23a6Fck2A3sX
         3b4/0qhKFApUv10DDMv7M6+CwNrfBAU2JX2usfNiE0CByOCPn+2JwNQtOHd0szvwXhm8
         bj76q1OHdvmMK0FCg4rvw0hUrIxqlL3LwNwonxB0ydEZa+13El3e6tdv+D9Jyp5DlBmz
         H7A0P98uwgrnWO7eD/Moxeb+RRFniZ5dl0luIrOJ0+UJK0xDxE4CzvMTC3G6Jd6WoeUv
         x9s624qQOUj8oq42yFxKvzyl11KXDdMofUifqFKcNG3ZW7w2/7bZTIPPyngo5mebISVd
         6m7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611170; x=1798215970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mtdtyixw8z6t/PAR6suS/69LVqNIm3kVPbmGGZFB1kE=;
        b=h9HiUZ43qbkFnZOT0c0LH3A5hrdkfU2Hx0zybm9bN3Hw3dXOGnqIG/Ws7Co/fXm0Dz
         Z3zFYUGfHtAJ5KueZkE6vzkGQmheZO/xIq2vw9Y6AzScp9OSvfbYAZBLkCgTb6IcYYBP
         coyQS1xa5JQBr4KAEFKfbJpzl3/UYXOgBar6f0xf4Srh/+LMDxOE190vn5qdQ70CvNSk
         YC0/LMU7STWTBW3WBE8ItObjeNR3kTqDi2esmCcMl4scT/30dehUyhYImBlWgyZZydyL
         DxaJ2K6vgMK4FxTP7r9pJpu2ok4qvvpL1h/dNfYXcpZRwrMQhJybcvO6Jlct97bUvsrD
         CjsA==
X-Forwarded-Encrypted: i=1; AL+hErH+WnFK369VMLY/l8oW/gPDPY4cPbFipgU6W+wXXmmgBxKEaWCdWtlCh8FCc92pnKAbV2XQ9bPQMSZEhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBi84wODGNrcDW9Sq5/rREDHH+mhlLs6JDSiBrI9FJOETjzhaA
	9iXqiBp2miWl+q4XIfTX9L1kHdYf9dKVzbNurYl5Mby5OwfxGX76cRzp
X-Gm-Gg: AZFdTZcV5Pv4SWOWA+V2ICFePzBRmXOHLahLeCf/S6a6xkJ+CXZfJ0w+oKPu+u30ekA
	QIuXMfo8Z+ZRYt1BITMwNb+yK5k68Qa2BRXrLPPFymQpblPnTYua2HRJphhu0IjgNKjhLiMyuHQ
	psBze/EFNVT7Lb43FhwQgK96fVaE4Da/Wrr4rzmW49mCtCLPs4BD2impmF/KOUhouWBPYRgqS2X
	E/nhQGRgRsZQ0D4ddo9tsb82j0Mobypocj1E0EaWpVUBC3Q9MnrpC+BLzYnOkR6rVn3A7IPO6EJ
	BUbFwFGjVv9XlpGDfHKpWAweZoU58O3pm1FbrCB0pQk/NFzcNf7tW5p2EQ9+MlKi0UXCNJlNY8R
	TUrrlpUAKJ6OnFrgc0KZbIX7ohoQcfjsOuI2158SFGWzszixle3+mzoZDq3omJ3S5/QGoaimV0r
	ZZa9hYtX1u0TRNlZZMhLRev8eftzLHALUDFUxxCByUk4ynouaC2U9/Iaaq573F0u00bNp9EnGkJ
	ZjZV/oC8siJYSeFBDDYrj9NtQ71h44keo+fE7bqtACWa8BhLamSLyGME3vIAUrJKbidM2qniGxQ
	kztKqcj+lwUPqGUCIe4K5fLORxZzmAqpgSmTPQ1fX2mfUsdMYlUnxqkHRfNz6kcpS2fituigWNZ
	zgeoMcu7KJwHFzdEPROFBMo/MrR9glMWi
X-Received: by 2002:a2e:a912:0:b0:3b0:2b04:e3e2 with SMTP id 38308e7fff4ca-3bba1c5323bmr17040781fa.3.1797611170231;
        Fri, 18 Dec 2026 08:26:10 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:26:08 -0800 (PST)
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
Subject: [PATCH v12 13/13] drm/tegra: Add support for 8-bit CPU interface
Date: Fri, 18 Dec 2026 18:25:07 +0200
Message-ID: <20261218162507.144870-14-clamor95@gmail.com>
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

The display controller in Tegra20/30 SoCs features an 8-bit SPI interface
that closely resembles the MIPI DBI Type B protocol and is referred to as
'8-bit CPU'. Each display controller provides two such interfaces, which
can be used to send MIPI DCS commands to initialize and control the panel
while image data is transmitted via 16/18/24-line RGB.

The '8-bit CPU', although being the DC interface, is modeled using a
bridge framework for flexibility and convenience. This implementation does
not change the existing codebase besides registering the bus.

Suggested-by: Mikko Perttunen <mperttunen@nvidia.com> # DC command transfer
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/Kconfig  |   2 +
 drivers/gpu/drm/tegra/Makefile |   1 +
 drivers/gpu/drm/tegra/dbi.c    | 500 +++++++++++++++++++++++++++++++++
 drivers/gpu/drm/tegra/dc.c     |   8 +-
 drivers/gpu/drm/tegra/dc.h     |   5 +
 5 files changed, 514 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/tegra/dbi.c

diff --git a/drivers/gpu/drm/tegra/Kconfig b/drivers/gpu/drm/tegra/Kconfig
index 8a3b16aac5d68..cff8a960eab81 100644
--- a/drivers/gpu/drm/tegra/Kconfig
+++ b/drivers/gpu/drm/tegra/Kconfig
@@ -12,6 +12,8 @@ config DRM_TEGRA
 	select DRM_BRIDGE_CONNECTOR
 	select DRM_DISPLAY_DP_AUX_BUS
 	select DRM_KMS_HELPER
+	select DRM_MIPI_DBI
+	select DRM_MIPI_DBI_BUS
 	select DRM_MIPI_DSI
 	select DRM_PANEL
 	select FB_DMAMEM_HELPERS if DRM_FBDEV_EMULATION
diff --git a/drivers/gpu/drm/tegra/Makefile b/drivers/gpu/drm/tegra/Makefile
index e399b40d64a1d..ae7fccb3d6421 100644
--- a/drivers/gpu/drm/tegra/Makefile
+++ b/drivers/gpu/drm/tegra/Makefile
@@ -18,6 +18,7 @@ tegra-drm-y := \
 	hdmi.o \
 	mipi-phy.o \
 	dsi.o \
+	dbi.o \
 	sor.o \
 	dpaux.o \
 	gr2d.o \
diff --git a/drivers/gpu/drm/tegra/dbi.c b/drivers/gpu/drm/tegra/dbi.c
new file mode 100644
index 0000000000000..f76e1d274923d
--- /dev/null
+++ b/drivers/gpu/drm/tegra/dbi.c
@@ -0,0 +1,500 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Nvidia Tegra20/30 MIPI-DBI Type B host driver
+ *
+ * Copyright (C) 2026 Svyatoslav Ryhel <clamor95@gmail.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/kernel.h>
+#include <linux/media-bus-format.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/string.h>
+
+#include <drm/drm_atomic_helper.h>
+#include <drm/drm_bridge.h>
+#include <drm/drm_drv.h>
+#include <drm/drm_mipi_dbi.h>
+#include <drm/drm_mipi_dbi_bus.h>
+#include <drm/drm_of.h>
+
+#include <video/mipi_display.h>
+
+#include "dc.h"
+
+enum tegra_dbi_dc_signal {
+	TEGRA_DBI_COMMAND,
+	TEGRA_DBI_DATA
+};
+
+#define TEGRA_DBI_DATA_PINS_MAX			8
+#define TEGRA_DBI_DC_TIMEOUT_MSEC		100
+
+static const u32 tegra_dbi_pin_regs[] = {
+	DC_COM_PIN_OUTPUT_ENABLE(0),
+	DC_COM_PIN_OUTPUT_ENABLE(1),
+	DC_COM_PIN_OUTPUT_ENABLE(2),
+	DC_COM_PIN_OUTPUT_ENABLE(3),
+	DC_COM_PIN_OUTPUT_POLARITY(0),
+	DC_COM_PIN_OUTPUT_POLARITY(1),
+	DC_COM_PIN_OUTPUT_POLARITY(2),
+	DC_COM_PIN_OUTPUT_POLARITY(3),
+	DC_COM_PIN_OUTPUT_DATA(0),
+	DC_COM_PIN_OUTPUT_DATA(1),
+	DC_COM_PIN_OUTPUT_DATA(2),
+	DC_COM_PIN_OUTPUT_DATA(3),
+	DC_COM_PIN_OUTPUT_SELECT(0),
+	DC_COM_PIN_OUTPUT_SELECT(1),
+	DC_COM_PIN_OUTPUT_SELECT(2),
+	DC_COM_PIN_OUTPUT_SELECT(3),
+	DC_COM_PIN_OUTPUT_SELECT(4),
+	DC_COM_PIN_OUTPUT_SELECT(5),
+	DC_COM_PIN_OUTPUT_SELECT(6),
+};
+
+struct tegra_dbi_priv {
+	struct device *dev;
+	struct tegra_dc *dc;
+	struct device_node *dbi_np;
+
+	struct mipi_dbi dbi;
+	struct mipi_dbi_host dbi_host;
+
+	struct drm_bridge bridge;
+	struct drm_bridge *next_bridge;
+
+	const struct tegra_dbi_interface *interface;
+	u32 com_pin_backup[ARRAY_SIZE(tegra_dbi_pin_regs)];
+
+	bool active;
+};
+
+struct tegra_dbi_interface {
+	u32 dc_pin;
+	u32 rw_pin;
+	u32 cs_pin;
+	u32 data_pins[TEGRA_DBI_DATA_PINS_MAX];
+};
+
+static inline struct tegra_dbi_priv *mipi_dbi_to_tegra_dbi(struct mipi_dbi *dbi)
+{
+	return container_of(dbi, struct tegra_dbi_priv, dbi);
+}
+
+static inline struct tegra_dbi_priv *dbi_host_to_tegra_dbi(struct mipi_dbi_host *host)
+{
+	return container_of(host, struct tegra_dbi_priv, dbi_host);
+}
+
+static inline struct tegra_dbi_priv *bridge_to_tegra_dbi(struct drm_bridge *bridge)
+{
+	return container_of(bridge, struct tegra_dbi_priv, bridge);
+}
+
+static void tegra_dbi_pin_configure(struct tegra_dc *dc, u32 pin)
+{
+	u32 reg_idx, value;
+
+	reg_idx = PIN_REGISTER_INDEX(pin);
+
+	value = tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_ENABLE(reg_idx));
+	value &= ~PIN_VALUE_BIT(pin);
+	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_ENABLE(reg_idx));
+
+	value = tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_POLARITY(reg_idx));
+	value &= ~PIN_VALUE_BIT(pin);
+	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_POLARITY(reg_idx));
+
+	reg_idx = PIN_SELECT_REGISTER_INDEX(pin);
+
+	value = tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
+	value &= ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(pin));
+	value |= PIN_OUTPUT_SELECT_OUT(PIN_SELECT_SHIFT(pin));
+	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
+}
+
+static void tegra_dbi_pin_set(struct tegra_dc *dc, u32 pin, bool value)
+{
+	u32 val = PIN_UNMASK_BIT(pin);
+	u32 pin_reg = PIN_REGISTER_INDEX(pin);
+
+	if (value)
+		val |= PIN_VALUE_BIT(pin);
+
+	tegra_dc_writel(dc, val, DC_COM_PIN_OUTPUT_DATA(pin_reg));
+}
+
+static void tegra_dbi_write(struct tegra_dbi_priv *priv,
+			    enum tegra_dbi_dc_signal signal, u8 value)
+{
+	struct tegra_dc *dc = priv->dc;
+	const struct tegra_dbi_interface *interface = priv->interface;
+
+	tegra_dbi_pin_set(dc, interface->dc_pin, signal);
+
+	tegra_dbi_pin_set(dc, interface->cs_pin, 0);
+	tegra_dbi_pin_set(dc, interface->rw_pin, 0);
+
+	for (int i = 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
+		tegra_dbi_pin_set(dc, interface->data_pins[i], field_get(BIT(i), value));
+
+	tegra_dbi_pin_set(dc, interface->rw_pin, 1);
+	tegra_dbi_pin_set(dc, interface->cs_pin, 1);
+}
+
+static int tegra_dbi_dbi_command(struct mipi_dbi *dbi, u8 *cmd, u8 *param, size_t num)
+{
+	struct tegra_dbi_priv *priv = mipi_dbi_to_tegra_dbi(dbi);
+	u8 command = *cmd;
+
+	/* Blocks all commands when interface is not active */
+	if (!priv->active)
+		return -ENODEV;
+
+	tegra_dbi_write(priv, TEGRA_DBI_COMMAND, command);
+
+	for (int i = 0; i < num; i++)
+		tegra_dbi_write(priv, TEGRA_DBI_DATA, param[i]);
+
+	return 0;
+}
+
+static int tegra_dbi_host_attach(struct mipi_dbi_host *host, struct mipi_dbi_device *dbidev)
+{
+	struct tegra_dbi_priv *priv = dbi_host_to_tegra_dbi(host);
+	struct drm_bridge *bridge;
+
+	bridge = of_drm_get_bridge_by_endpoint(priv->bridge.of_node, 1, -1);
+	if (IS_ERR(bridge))
+		return PTR_ERR(bridge);
+
+	priv->next_bridge = bridge;
+
+	return 0;
+}
+
+static void tegra_dbi_host_detach(struct mipi_dbi_host *host, struct mipi_dbi_device *dbidev)
+{
+	struct tegra_dbi_priv *priv = dbi_host_to_tegra_dbi(host);
+
+	drm_bridge_clear_and_put(&priv->next_bridge);
+}
+
+static const struct mipi_dbi_host_ops tegra_dbi_host_ops = {
+	.attach = tegra_dbi_host_attach,
+	.detach = tegra_dbi_host_detach,
+};
+
+static void tegra_dbi_init_interface(struct tegra_dbi_priv *priv)
+{
+	const struct tegra_dbi_interface *interface = priv->interface;
+	struct tegra_dc *dc = priv->dc;
+
+	/* Deassert active-low strobes before switching pins to output mode */
+	tegra_dbi_pin_set(dc, interface->cs_pin, 1);
+	tegra_dbi_pin_set(dc, interface->rw_pin, 1);
+
+	tegra_dbi_pin_configure(dc, interface->dc_pin);
+	tegra_dbi_pin_configure(dc, interface->rw_pin);
+	tegra_dbi_pin_configure(dc, interface->cs_pin);
+
+	for (int i = 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
+		tegra_dbi_pin_configure(dc, interface->data_pins[i]);
+}
+
+static void tegra_dbi_atomic_enable(struct drm_bridge *bridge,
+				    struct drm_atomic_commit *state)
+{
+	struct tegra_dbi_priv *priv = bridge_to_tegra_dbi(bridge);
+	struct drm_bridge *next_bridge = priv->next_bridge;
+	struct tegra_dc *dc = priv->dc;
+	u32 value, reg_idx;
+	int ret;
+
+	tegra_dc_stop(dc);
+	ret = tegra_dc_wait_idle(dc, TEGRA_DBI_DC_TIMEOUT_MSEC);
+	if (ret) {
+		dev_err(priv->dev, "failed to wait for DC idle: %d\n", ret);
+		return;
+	}
+
+	tegra_dc_writel(dc, V_PULSE1_ENABLE, DC_DISP_DISP_SIGNAL_OPTIONS0);
+	tegra_dc_writel(dc, PULSE_POLARITY_LOW, DC_DISP_V_PULSE1_CONTROL);
+
+	tegra_dc_writel(dc, PULSE_END(1), DC_DISP_V_PULSE1_POSITION_A);
+	tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_B);
+	tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_C);
+
+	value = 1 << FRAME_INIT_SEQ_CYCLES_SHIFT |
+		DC_SIGNAL_VPULSE1 << INIT_SEQ_DC_SIGNAL_SHIFT |
+		INIT_SEQUENCE_MODE_PLCD | SEND_INIT_SEQUENCE;
+	tegra_dc_writel(dc, value, DC_DISP_INIT_SEQ_CONTROL);
+
+	/* Init cycle 1: WRITE_MEMORY_START, set LCD_PCLK and COMMAND */
+	tegra_dc_writel(dc, MIPI_DCS_WRITE_MEMORY_START, DC_DISP_SPI_INIT_SEQ_DATA_A);
+	tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_B);
+	tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_C);
+	tegra_dc_writel(dc, BIT(12) | BIT(14), DC_DISP_SPI_INIT_SEQ_DATA_D);
+
+	/*
+	 * Set the LDC pin to V Pulse 1. The secondary interface may require
+	 * LVP0 to be set to function 6 (V Pulse 1), but this is not confirmed.
+	 * TODO: parameterize this if needed.
+	 */
+	reg_idx = PIN_SELECT_REGISTER_INDEX(PIN_LDC);
+	value = tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
+	value &= ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(PIN_LDC));
+	value |= PIN_OUTPUT_SELECT_F4(PIN_SELECT_SHIFT(PIN_LDC));
+	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
+
+	/*
+	 * Known users of this interface use LSB alignment, which
+	 * corresponds to LD[23:0] = {R[7:0], G[7:0], B[7:0]} pin
+	 * routing. There is no consensus on how to best represent
+	 * this, so in case MSB users of DBI or LSB users of RGB appear
+	 * later, this should be parameterized in RGB.
+	 */
+	value = tegra_dc_readl(dc, DC_DISP_DISP_INTERFACE_CONTROL);
+	value |= DISP_ALIGNMENT_LSB;
+	tegra_dc_writel(dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
+
+	value = SC1_H_QUALIFIER(SC_H_QUALIFIER_NONE) |
+		SC0_V_QUALIFIER(SC_V_QUALIFIER_VACTIVE) |
+		SC0_H_QUALIFIER(SC_H_QUALIFIER_HACTIVE);
+	tegra_dc_writel(dc, value, DC_DISP_SHIFT_CLOCK_OPTIONS);
+
+	/*
+	 * Backup registers before unshadowing since actual register values
+	 * may differ and their state backed up now is the correct one.
+	 */
+	for (int i = 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
+		priv->com_pin_backup[i] = tegra_dc_readl(dc, tegra_dbi_pin_regs[i]);
+
+	/* Unshadow to set up command and data pins */
+	tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCESS);
+
+	tegra_dbi_init_interface(priv);
+	priv->active = true;
+
+	/*
+	 * DBI requires that the next bridge be enabled here in order to
+	 * send DCS commands, since the interface pins will subsequently be
+	 * reconfigured for video data.
+	 *
+	 * Using the prepare_prev_first flag in the panel will not work,
+	 * because the DBI bridge requires the panel to be enabled beforehand
+	 * for proper configuration.
+	 */
+	if (next_bridge && next_bridge->funcs && next_bridge->funcs->atomic_enable)
+		next_bridge->funcs->atomic_enable(next_bridge, state);
+
+	tegra_dbi_pin_set(dc, priv->interface->cs_pin, 0);
+
+	priv->active = false;
+
+	tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
+
+	for (int i = 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
+		tegra_dc_writel(dc, priv->com_pin_backup[i],
+				tegra_dbi_pin_regs[i]);
+
+	value = tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
+	value &= ~DISP_CTRL_MODE_MASK;
+	value |= DISP_CTRL_MODE_C_DISPLAY;
+	tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
+
+	tegra_dc_commit(dc);
+}
+
+static void tegra_dbi_atomic_disable(struct drm_bridge *bridge,
+				     struct drm_atomic_commit *state)
+{
+	struct tegra_dbi_priv *priv = bridge_to_tegra_dbi(bridge);
+	struct drm_bridge *next_bridge = priv->next_bridge;
+	struct tegra_dc *dc = priv->dc;
+	int ret;
+
+	for (int i = 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
+		priv->com_pin_backup[i] = tegra_dc_readl(dc, tegra_dbi_pin_regs[i]);
+
+	tegra_dc_stop(dc);
+	ret = tegra_dc_wait_idle(dc, TEGRA_DBI_DC_TIMEOUT_MSEC);
+	if (ret) {
+		dev_err(priv->dev, "failed to wait for DC idle: %d\n", ret);
+		return;
+	}
+
+	tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCESS);
+
+	tegra_dbi_init_interface(priv);
+	priv->active = true;
+
+	/*
+	 * DBI requires that the next bridge be disabled here in order to
+	 * send DCS commands, since the interface pins will subsequently be
+	 * reconfigured for video data and tegra_rgb_encoder_disable() will
+	 * be called before drm_panel_unprepare() runs in post_disable.
+	 */
+	if (next_bridge && next_bridge->funcs && next_bridge->funcs->atomic_disable)
+		next_bridge->funcs->atomic_disable(next_bridge, state);
+
+	priv->active = false;
+
+	tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
+
+	for (int i = 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
+		tegra_dc_writel(dc, priv->com_pin_backup[i],
+				tegra_dbi_pin_regs[i]);
+
+	tegra_dc_commit(dc);
+}
+
+static int tegra_dbi_atomic_check(struct drm_bridge *bridge,
+				  struct drm_bridge_state *bridge_state,
+				  struct drm_crtc_state *crtc_state,
+				  struct drm_connector_state *conn_state)
+{
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+
+	/* Set safe default bus flags if panel does not specify them */
+	if (!bridge_state->input_bus_cfg.flags)
+		bridge_state->input_bus_cfg.flags = bridge->timings->input_bus_flags;
+
+	/* Default to positive sync */
+	if (!(adjusted_mode->flags &
+	      (DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_NHSYNC)))
+		adjusted_mode->flags |= DRM_MODE_FLAG_PHSYNC;
+
+	if (!(adjusted_mode->flags &
+	      (DRM_MODE_FLAG_PVSYNC | DRM_MODE_FLAG_NVSYNC)))
+		adjusted_mode->flags |= DRM_MODE_FLAG_PVSYNC;
+
+	return 0;
+}
+
+static int tegra_dbi_attach(struct drm_bridge *bridge,
+			    struct drm_encoder *encoder,
+			    enum drm_bridge_attach_flags flags)
+{
+	struct tegra_dbi_priv *priv = bridge_to_tegra_dbi(bridge);
+
+	if (!priv->next_bridge)
+		return -EPROBE_DEFER;
+
+	return drm_bridge_attach(bridge->encoder, priv->next_bridge, bridge,
+				 flags);
+}
+
+static const struct drm_bridge_funcs tegra_dbi_funcs = {
+	.attach = tegra_dbi_attach,
+
+	.atomic_enable = tegra_dbi_atomic_enable,
+	.atomic_disable = tegra_dbi_atomic_disable,
+	.atomic_check = tegra_dbi_atomic_check,
+
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+};
+
+static const struct tegra_dbi_interface tegra_dbi_idx[] = {
+	/* Nvidia Primary 8-bit CPU interface configuration */
+	{
+		.dc_pin = PIN_LDC,
+		.rw_pin = PIN_LSC0,
+		.cs_pin = PIN_LCSN,
+		.data_pins = {
+			PIN_LD0, PIN_LD1, PIN_LD2, PIN_LD3,
+			PIN_LD4, PIN_LD5, PIN_LD6, PIN_LD7,
+		},
+	},
+	/* Nvidia Secondary 8-bit CPU interface configuration */
+	{
+		.dc_pin = PIN_LVP0,
+		.rw_pin = PIN_LSC1,
+		.cs_pin = PIN_LM0,
+		.data_pins = {
+			PIN_LHP1, PIN_LM1, PIN_LDI, PIN_LPP,
+			PIN_LPW0, PIN_LPW2, PIN_LVP1, PIN_LHP0,
+		},
+	},
+};
+
+static const struct drm_bridge_timings default_tegra_dbi_timings = {
+	.input_bus_flags = DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			   DRM_BUS_FLAG_SYNC_SAMPLE_NEGEDGE |
+			   DRM_BUS_FLAG_DE_HIGH,
+};
+
+static void tegra_dbi_node_put(void *dbi_np)
+{
+	of_node_put(dbi_np);
+}
+
+int tegra_dc_dbi_probe(struct tegra_dc *dc)
+{
+	struct device *dev = dc->dev;
+	struct device_node *dbi_np __free(device_node) =
+		of_get_available_child_by_name(dev_of_node(dev), "dbi");
+	struct mipi_dbi_device *dbidev;
+	struct tegra_dbi_priv *priv;
+	struct device_node *np;
+	u32 interface = 0;
+	int ret;
+
+	if (!dbi_np || !of_device_is_available(dbi_np))
+		return -ENODEV;
+
+	of_property_read_u32(dbi_np, "nvidia,interface", &interface);
+	if (interface != 0 && interface != 1)
+		return dev_err_probe(dev, -EINVAL, "Wrong interface value: %d\n", interface);
+
+	priv = devm_drm_bridge_alloc(dev, struct tegra_dbi_priv, bridge,
+				     &tegra_dbi_funcs);
+	if (IS_ERR(priv))
+		return PTR_ERR(priv);
+
+	priv->dc = dc;
+	priv->dev = dev;
+	priv->interface = &tegra_dbi_idx[interface];
+	priv->dbi_np = of_node_get(dbi_np);
+
+	ret = devm_add_action_or_reset(dev, tegra_dbi_node_put, priv->dbi_np);
+	if (ret)
+		return ret;
+
+	/* Initialize MIPI DBI interface */
+	mutex_init(&priv->dbi.cmdlock);
+	priv->dbi.command = tegra_dbi_dbi_command;
+
+	priv->dbi_host.dev = dev;
+	priv->dbi_host.dbi = &priv->dbi;
+	priv->dbi_host.ops = &tegra_dbi_host_ops;
+
+	priv->bridge.of_node = priv->dbi_np;
+	priv->bridge.timings = &default_tegra_dbi_timings;
+
+	ret = devm_drm_bridge_add(dev, &priv->bridge);
+	if (ret)
+		return ret;
+
+	np = of_graph_get_remote_node(dbi_np, 1, -1);
+	if (!np)
+		return -ENODEV;
+
+	dbidev = devm_mipi_dbi_device_register(dev, &priv->dbi_host, np);
+	of_node_put(np);
+	if (IS_ERR(dbidev))
+		return dev_err_probe(dev, PTR_ERR(dbidev),
+				     "Failed to register DBI device\n");
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/tegra/dc.c b/drivers/gpu/drm/tegra/dc.c
index c9df14544ced0..a4ba5da9036f3 100644
--- a/drivers/gpu/drm/tegra/dc.c
+++ b/drivers/gpu/drm/tegra/dc.c
@@ -2065,7 +2065,7 @@ static void tegra_dc_set_clock_rate(struct tegra_dc *dc,
 	tegra_dc_update_voltage_state(dc, state);
 }
 
-static void tegra_dc_stop(struct tegra_dc *dc)
+void tegra_dc_stop(struct tegra_dc *dc)
 {
 	u32 value;
 
@@ -2086,7 +2086,7 @@ static bool tegra_dc_idle(struct tegra_dc *dc)
 	return (value & DISP_CTRL_MODE_MASK) == 0;
 }
 
-static int tegra_dc_wait_idle(struct tegra_dc *dc, unsigned long timeout)
+int tegra_dc_wait_idle(struct tegra_dc *dc, unsigned long timeout)
 {
 	timeout = jiffies + msecs_to_jiffies(timeout);
 
@@ -3381,6 +3381,10 @@ static int tegra_dc_probe(struct platform_device *pdev)
 		}
 	}
 
+	err = tegra_dc_dbi_probe(dc);
+	if (err < 0 && err != -ENODEV)
+		return dev_err_probe(&pdev->dev, err, "failed to probe DBI\n");
+
 	err = tegra_dc_rgb_probe(dc);
 	if (err < 0 && err != -ENODEV)
 		return dev_err_probe(&pdev->dev, err,
diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
index d22d96f316644..9ef17854c650b 100644
--- a/drivers/gpu/drm/tegra/dc.h
+++ b/drivers/gpu/drm/tegra/dc.h
@@ -164,6 +164,8 @@ struct tegra_dc_window {
 /* from dc.c */
 bool tegra_dc_has_output(struct tegra_dc *dc, struct device *dev);
 void tegra_dc_commit(struct tegra_dc *dc);
+void tegra_dc_stop(struct tegra_dc *dc);
+int tegra_dc_wait_idle(struct tegra_dc *dc, unsigned long timeout);
 int tegra_dc_state_setup_clock(struct tegra_dc *dc,
 			       struct drm_crtc_state *crtc_state,
 			       struct clk *clk, unsigned long pclk,
@@ -177,6 +179,9 @@ void tegra_dc_rgb_remove(struct tegra_dc *dc);
 int tegra_dc_rgb_init(struct drm_device *drm, struct tegra_dc *dc);
 int tegra_dc_rgb_exit(struct tegra_dc *dc);
 
+/* from dbi.c */
+int tegra_dc_dbi_probe(struct tegra_dc *dc);
+
 #define DC_CMD_GENERAL_INCR_SYNCPT		0x000
 #define DC_CMD_GENERAL_INCR_SYNCPT_CNTRL	0x001
 #define  SYNCPT_CNTRL_NO_STALL   (1 << 8)
-- 
2.53.0

