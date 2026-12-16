Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436248;
	b=1pWXKGZ4sAcx49n3ZSKYyL9uV4sGKzBCcvhcULBJNmOjDgAwTVRIKrGak1rokruKUqIc
	 ecfNHRE4GFo3ZIAjSj/mS3xXp6x4fKy5T0/Em4ijv9hvriN95VkKA8oqxpI3alTMPg56Y
	 s6yjkieH0DrbwIOwPExFrxALM2e9JX/k/yTpCU4BPE2PT1Ye9NPHs3zTcZVtIfgBu6rXi
	 tL37ENcVkn6h/BvMUCac8vLl80YZ05g88DrYKTulz9KFisF5u+/020/LeEVOu0SGCJsJs
	 zuW6O7tTDsE3YY3XIgk+D6/X3TnpPmPKB0i81NzBkeD3zp2CeVhLHnVyr+upYL8T79g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x2W2ySX5OYdpjMhqml30oyZKiCaJ+sXiMvS3QMZ3Emo=;
	b=5j9aal1smldnqY9K3EJ1WG9eM5VTtvjurRi8YblH0moDS/ukbx5PHd3FhpJjGWf1sdvM
	 oYdSAD9lGydOFZYWxQmB9oRcg1F9zwkcxfej2FakxHDaDNTXJ5jrjjWk2x1qYHY/jlIKz
	 aqRyX23YqNMm8zxntdQsPDOvbUbuKrjooXSVR8qyMcPtDhE2X07DWKsjkVqlb2KWjCQAn
	 HroQBlqu/+NJhgeu9l9nXZ6/DL4y3zNXuJCG7vZqiTZqsER2I+/YvWTZD1I3wWXiX0bfY
	 q+IObFz81PVB56gw2/iPHzVcijly5jCos4r/OftZMObrEoNv4xLT75e3+ZyBy6TPoaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=or2yGi1b;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C46606A6BD
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C46606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=or2yGi1b
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a4128725so1510680e87.3
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436246; x=1798041046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2W2ySX5OYdpjMhqml30oyZKiCaJ+sXiMvS3QMZ3Emo=;
        b=or2yGi1bp6kN7zPm2a5ETtEoXHNddl0P3i+BI2DPxPS3z1WmiJaBzXKB3JXIdgItTQ
         u22+OueX5q8PkoKFkH0l/yZE4ix22CGRu1QhZPRIN1/Y7S0oAi2YG/Et1pcu8KJ0Q0P3
         dQWY+ml293HW15UO0CotIbU6uooLrlGx3RA94tKBckaXVhV9i5edQr9mRMnYTwtd0ssr
         4VmKkgmtAMFbhHULQ39vasugvF+Y8ERwx0lLhL+Yabhp4TXGeYzHHl8Xll+r7+8831FL
         iV55g+jaCUC+TR3ROUVGJidw2ssT9Xomu8TLkrKbKHZbqHA3M+Y76io/f2yQH2gUKBeD
         hJCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436246; x=1798041046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x2W2ySX5OYdpjMhqml30oyZKiCaJ+sXiMvS3QMZ3Emo=;
        b=AtBWYc8gYFr51z1oVfsMBomDctPKQUB2r46cBQGjpeXVlCK7szj0LUxgu7OErjxOww
         ezOto3p/594K9Xy6MOl+Q64xIJcjafd7oB5WqIvCvhozo+o0UPagA0hbTLm2/syBNxkS
         JfzeynmGhz6ordgIBCypcEyNMcWnqEfFLiBMKPeNEOvpMdZZLrp+J+Ukk1LyVotmJBjO
         6aQqYHWA9TK6bZ0HmiTRDTdMUUJqNAKkSazPSFmZfbcHlt1l75ok+r14mF4hmXyk63ld
         TfNw0hEl5yhiE2LHdr0r2q6ihNMPQUGJkMrBmnM+ui6aXTcC3RsBN4/utlX7s7KFaR+b
         z6jQ==
X-Forwarded-Encrypted: i=1; AL+hErHzvSs9hYalyaUtquPsyt+VfqPGiumeSjfmcXI/fLdOQ//341tjf4dWuFuM7O075HwB5szdr5MWHCyzdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlaK5tn/iF72ldjn+8OQhqyH/yyV6wDbKzS2HS1lXT0wrUwj95
	U9v91vjbO1ChDWesjkmsCwcw85yzWXjsqZBPktpcgCFlZf7H563led+q
X-Gm-Gg: AZFdTZck6b+R/b36RUA/ChFZbPwP3f4DxOVhDwswLHVoEpPwDLCnIx9Rb99zAgGviid
	1Qtkl2A/3AByGcAW6h2S5ft0CQkvwtQqSXKuclCiHQghiXJv+B0CuKCY4sKW2IwCpCPmYoAk/9c
	gmbliaX49V90V351ep+lL79Wbm4X+gCPi6c3uPbKRDiPPssVo6laegJCEcfnShTlnWEVmdioiKv
	0JBAhOkWFeBPp8K3QRJYX+gjemk4AbgdVq+1rucwojCmuN/3U2Fo5yTliatKOLo1bU3spKktQi8
	Bao/d7B7ZBLwu5IZOK2WmW1FwD8qyUbcNwWpeUdKg+8U2V98cX5JCJNu1UGsgLqLhfKbGir4Ocn
	kMuvJk5yaE/Lmv+M3JIDjZQwuehLSfhsy6JZOZ844HwApvXgldTJgtrlywi1vvnjA/lWsSOxmri
	ChnWHGhEUB91DmpzLYU06n4ilH6SKTrce7BrLlas3I7w09Ul1Am0C/G4ZQVlzEbYaE/CEDhHZdm
	ttCQsZOaY2S96s/BEHUQsuUd0ehq0ioUlF5tDMSVX56jv/Em5q/1jlrJnSY0mMMYzbR1z5QX868
	bK6dYx7DCVoLl9P7LdzhGhFd1bum/7C9jhxn151DJPbClRkRQB6CYMjW0NTSMAnCL50c5vU+CcL
	GRwf7F+JUyedHC4B8mlsMzKfD8w5TY50=
X-Received: by 2002:a05:6512:609c:b0:5c0:a67:e7d1 with SMTP id 2adb3069b0e04-5c54c01bdf5mr919593e87.12.1797436245409;
        Wed, 16 Dec 2026 07:50:45 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:44 -0800 (PST)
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
Subject: [PATCH v11 13/13] drm/tegra: Add support for 8-bit CPU interface
Date: Wed, 16 Dec 2026 17:49:56 +0200
Message-ID: <20261216154956.405944-14-clamor95@gmail.com>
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
 drivers/gpu/drm/tegra/Kconfig  |   1 +
 drivers/gpu/drm/tegra/Makefile |   1 +
 drivers/gpu/drm/tegra/dbi.c    | 508 +++++++++++++++++++++++++++++++++
 drivers/gpu/drm/tegra/dc.c     |   8 +-
 drivers/gpu/drm/tegra/dc.h     |   5 +
 5 files changed, 521 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/tegra/dbi.c

diff --git a/drivers/gpu/drm/tegra/Kconfig b/drivers/gpu/drm/tegra/Kconfig
index 8a3b16aac5d68..6f57fd3985edc 100644
--- a/drivers/gpu/drm/tegra/Kconfig
+++ b/drivers/gpu/drm/tegra/Kconfig
@@ -12,6 +12,7 @@ config DRM_TEGRA
 	select DRM_BRIDGE_CONNECTOR
 	select DRM_DISPLAY_DP_AUX_BUS
 	select DRM_KMS_HELPER
+	select DRM_MIPI_DBI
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
index 0000000000000..61da39cadfd54
--- /dev/null
+++ b/drivers/gpu/drm/tegra/dbi.c
@@ -0,0 +1,508 @@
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
+	tegra_dbi_pin_set(dc, interface->cs_pin, 1);
+	tegra_dbi_pin_set(dc, interface->rw_pin, 1);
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
+	bridge->type = DRM_MODE_CONNECTOR_DPI;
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
+	if (ret)
+		return;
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
+	tegra_dc_commit(dc);
+
+	value = tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
+	value &= ~DISP_CTRL_MODE_MASK;
+	value |= DISP_CTRL_MODE_C_DISPLAY;
+	tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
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
+	if (ret)
+		return;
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
+static enum drm_mode_status tegra_dbi_mode_valid(struct drm_bridge *bridge,
+						 const struct drm_display_info *info,
+						 const struct drm_display_mode *mode)
+{
+	if (mode->hdisplay > 800)
+		return MODE_H_ILLEGAL;
+
+	if (mode->vdisplay > 800)
+		return MODE_V_ILLEGAL;
+
+	return MODE_OK;
+}
+
+static const struct drm_bridge_funcs tegra_dbi_funcs = {
+	.attach = tegra_dbi_attach,
+	.mode_valid = tegra_dbi_mode_valid,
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
+	/* Missing node means that DBI is not used, continue DC probe */
+	if (!dbi_np)
+		return 0;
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
+		return -EINVAL;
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
index c9df14544ced0..fbd12fe1ec5f9 100644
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
+	if (err)
+		return dev_err_probe(&pdev->dev, err, "failed to probe DBI\n");
+
 	err = tegra_dc_rgb_probe(dc);
 	if (err < 0 && err != -ENODEV)
 		return dev_err_probe(&pdev->dev, err,
diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
index f6afa48e31b0b..ef927492f51c4 100644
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

