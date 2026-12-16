Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432491;
	b=mD+VGlaqOXhssLvAnAlptJSKjPleDv1p1BxpNBI4gLmzBNY8at0rpPiB2XPx9DwDdjO6
	 BNV6A++tlJsu42rGZqmHAb6z2WnpxzSTmgdF9Ew+2GJZXPiF4RW2T/JCvA7/Y0vmJ0TX6
	 bzcpEsZGVvumT8HCw2cKHH29WpDnVLOux4nzYKx1pfy0THzRU2wzfIiw9tYBdEi9abuUK
	 WtBJ1lcIcWhN1Ljir3YvSIs3zZCDHjnBRzcp+2P6ja05JRhgc8Qjm8Yh6ui/Gmj9L+24M
	 xcEZtIBz8cFpPY+mSanNmmPs64LKuNQss32pFIk/YpIUzasaPz4NdNs9C8S70OkcvSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432491;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=plUlJjxUY1LJvl+E4qp4wGhMp/kSy2OAxYeMN4NKBoI=;
	b=Qurzg9WbG93MqM/aptepi4oU4WyVuhXTQIR2BxttHfAyJpnR+SOcy4MkPRpuG3Joq8cK
	 HQu0HiDqMIi3zWWGtd7HrMsO2DyiS/7ivYSFJwrzKX7CvTBaGCADYqSaZKNCPrdZyXif8
	 GPqliE2c++9P4Hw/TbHHZTvaXPf5sGD13YTQn3Yyc3PJ1BAiUPmp6/JU56GIAg04Yuvkm
	 /2TfpdtvvnPieOel8/ePVbLENCbhfzsO8X4FA5v2xnyu7Ry5iFrQAWKWfkU8zRKoItTqr
	 0rewAh+smtN+/hwaAR1Z5lU0SJWjDCjrCYYSVtNFTI3fbJRgjkk18yxEZyI6fGip3dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maeMSQoC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F298D606A32F;
	Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maeMSQoC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797432490;
	b=k8zO+jOwjlWXyJ76HkBsykF+4YFSEJH0o0q4T5HERSzNuch/QRorvuKzmcm3FH9udqOf
	 B1yKW/NpfHffloyGdKC/xPWpylcUNNNphaqM+AK4q0TygVcwPzhSQxlrPVQK2xzl62CAn
	 C+3X8pWmS3JALUkmHtyV/K8PwPhFDL6Qo+Xe1sT0u49851znQ01Wed2YWHu5Dx5tcOoJ5
	 AWzqIB7GsdZHE+eC7b1Yu5F/ZcWYDjgKJREj2f6O2Uz2QxsLSosoAlbhDU64sqKmyUJ82
	 p6tq53rXfjeqn19QEW16eC5GlMW5Zwb/HjcgGriXEnIZc2B3o8jtq2UrgitBtrcwanw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432490;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=plUlJjxUY1LJvl+E4qp4wGhMp/kSy2OAxYeMN4NKBoI=;
	b=aloBQgY6YMcXphW38V/lKnKTIv9kEc1/nUBWrYdmmaVjGlLQRW37diBllzUKOJOE5VEK
	 Z33Ci8e/WGIQ0GlVRXCEC+yJ48626+ZDbZN9L18NYvYM5WbnWVIqp7IytR28kPdz714DH
	 Qi9Jyc55o2Yawt2kZGLkv0tYQ0idTabQhl56Xz6pSKMZjO2SoVbjnhTVLe7hW0s18+XfM
	 g6M7lYHFyRqPepN1YgCkz8pV+9Y/W4tTQbZw2/Zla6IvBFk9IrfGeisgzoD1LaJ3lhrNP
	 +kFVwTMjRc7a6ALniJ+FHXZj4icOtB0YB5/tDbtg9ISa0z63X6kEf/kgLliE2gUvHkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02B8F1F01567;
	Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432490;
	bh=plUlJjxUY1LJvl+E4qp4wGhMp/kSy2OAxYeMN4NKBoI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=maeMSQoCixgHJhqN1/Ddtfg/PqUmqu35YURVHoyzX80pTRn95NCHZikH1e3xfJdxD
	 Z5/NIG3VoAi3YUz7deT+rO7fW6WY7CuZqGVE2OLM4GjdWmCUGdy13z+1ib7+dO1CDk
	 MkB1ECNEjWRVyKGUjfi6fSdy1qIth5on+/zoXzFW9UoEW20DNcJT4waQlXnjTYaojV
	 QzozlgOPiK20NNk63+7r8FGXYvxrPceckugsSYhXlfioGTX0WbEBKdAEvoqqnEJVQE
	 ABhpAMnSqBww1nM6FwrfGAlNMghPf9ii48uFMuxhwrWzWtVrN01EaJ67wBWFXZFutI
	 htPrpCD4vjbnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D33654760;
	Wed, 16 Dec 2026 14:48:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 16:47:38 +0200
Subject: [PATCH v2 02/11] drm/exynos: dpi: set the panel orientation on the
 connector
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-panel-orientation-v2-2-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
In-Reply-To: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>, 
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1031;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QYzw7xjf1cQus1VVuUySoHFwj3Izl6wHmpfas7rkMg0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqShJmqoZRx6mgoKE0yfN4cqDmS3CWC0JsK5h
 hNOBe956zSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkoQAKCRCLPIo+Aiko
 1fVKB/wPF5PLpBXLFPBbRppef1P/L9UU+BzIFo+Qx5OmP8/qCbna7Gb8e3rmtMJRE8kIJORxzFz
 I7fCMUBfSnzKvtH2Bfnf8YWP6IRRgnWSnQdA6V9QuEYT2iImqDNlHkGbd8OoSTbW9l7o7ohhmHc
 MEQ6hZqK9T0YrVITOdXKdkNJz0xNCdWwrpAPq666GDfuLc5wQFAqG3TC98RF4lx6fgpwvi7Wgeh
 9l/cXyE26JJS48dWTKqfpkKqQUd2xMLp5qKpMEWwP1fx/f0Q1wQk5xswKkELnvgt0+a8qQupVqZ
 tI4nlefzPlwNQpPQS1Wzr6Z4+WfY/bzkCglSKVYWzlQ0pbW0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The panel is used directly, without the panel bridge, so nothing sets
its orientation on the connector apart from the workaround in the
get_modes() of some panel drivers, which runs too late.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
index 69e945290096..678912d2a052 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -109,6 +109,13 @@ static int exynos_dpi_create_connector(struct drm_encoder *encoder)
 	}
 
 	drm_connector_helper_add(connector, &exynos_dpi_connector_helper_funcs);
+
+	ret = drm_connector_set_orientation_from_panel(connector, ctx->panel);
+	if (ret) {
+		DRM_DEV_ERROR(ctx->dev, "failed to set panel orientation\n");
+		return ret;
+	}
+
 	drm_connector_attach_encoder(connector, encoder);
 
 	return 0;

-- 
2.47.3


