Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432494;
	b=5LHIa92jaiwsP8l6QesJrJD8ONkFlDQiFKUoFFOwDb5YIkApX8U/kY0ps/WFKX+4obnL
	 VK4wa3Hq9gOX9G1D1CLcZo+moO2U61CwacAlI9y4jFM2XdWnObHOmWqbAOQGeuGB2niRQ
	 hKLoduxROAOO4R4FbNJKgHlqOh2VGH8PEzzL/fCUscmXkl4QtdMGH4TKz3k43B0rpssQK
	 4VJ0b8OZ+DFHbyNlADM9SIpjklEo1rOK6izOgaWRKRU+fMCri7Pch8GSNeRiuBlnzS7Ew
	 +fuPb1KO7Ta6+VCbvm0QSM/DTBBpA91sitfXgx6yx9s1iIZozbL1Bs6eFr8xJA1G2kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432494;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0YvIiH62mnBVQkmh0CHuKx02qofX9eHSBooSGeBMYQ0=;
	b=Q0pbxomTHSdTWl3IPJpAEHenOVaxb4mkhZW2qYa4/cI17uR1t0maMbQq2YEgrH0IbDo+
	 L/BpRuAWCyqbtgUPTHeoFogLESLwjnoXijQrRcCkac2Uu1DHe6HNtW61GE4RtgofFnrNd
	 +mDh1a3zJy71x+E/0gf9n46zDIUi0vU+Mhis/uKrDkn3ZSvSv7WSsqAg/krUC8y6pWqAg
	 ugn57QbC40bETKzyy8OwOnPajSvlDx0RHI2Rm4vQkuXVF6YFnl1Kn07Nh50xguS0GH4ER
	 ATdIA/ZzCV2UA9Pw/DIDktmf8rTguF1wJBN5CmiLTwxn0/3PQRMIXUbQHNoKiVhYk4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlG1POF1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352E7606A69F;
	Wed, 16 Dec 2026 14:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlG1POF1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797432493;
	b=kO+KpNQUfA3ruVc5Uj9zvbLwuLwXSCiSjsAmaPl+7JXY9QZRG2WDnHIWY6TObTRx6oQB
	 3ojiB6evjof7LLioZVOHoSr67jGMeHNiw28FX4mHadDm9qRRgloDVd8pzEaIWOkTVE+zt
	 6YGSBXCAjC6JUHu9R1ZyMV0+0qVoYRzhMgjMuIgT1Mi/MvJWOW1jguJiBget5T1cEGlKL
	 NlH1zuaKENq53lMS3aICCZzaRp3gF/XOGRW3vEOLmmc8JFZjGy+VvngAyCyJtX91v2C1j
	 CSvqOZ1UCAZa7ecZhNZqEo8Eh/u1ALg1MkR8TUZpAx69WCWgCekWua5SPW9GVrigw2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432493;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0YvIiH62mnBVQkmh0CHuKx02qofX9eHSBooSGeBMYQ0=;
	b=xfDl0t/apz/Mbc6ol/qR9CW12sZmFSaD3OtsCjt7LF2RED/nMkyaQLDEAVrWjz9QVM/8
	 OltftHn26DHEdBxoQvHnZ9gMGFHQ4Wk86YJj4LOOOIPpd+Jzu8DxJukQDH6rYuDm0426R
	 oqLIbzQqjgr2/8roNb7vfn3Zpdj1q5rDSbzE87wrx2REb4Bm2bZxBgbZqYITaVcyzNpop
	 2TDRpkF7YbrQHk1E+qO+VvKB2X2Kw/+ZIt6YUcpFLkfNqS9mXwn6jrTNc5UBJ+DVkUhEf
	 HAuV1/TRWmSNf7V4tPXhYy27W7juZcJaF6GPkTJJPJ+wBWCc//hGjgb0TMaXwItAqlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F14DF1F01562;
	Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432493;
	bh=0YvIiH62mnBVQkmh0CHuKx02qofX9eHSBooSGeBMYQ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XlG1POF1vP9GDo2qO1cgZtpT7bu9fV9RZj+clND4f2cuLQFfnXHp+LDOvNRP7zHan
	 6T/N7pJTDkV0cEYmqMODFqBASm3fhQRjsHpFcy66vFKwnFZw4yvJXlFAVjnrcJ4zwa
	 Hiw6UkvicBxNvhFvVpzH1Hj8W9dLyelIYuZ7Aidk3USUSyDQna/8nEtfr9cj7EmvWb
	 j3/0Wo0ZD56Be35Mpq9N+S9jneyN0aUp848vSSfR7kq5B2w9yQXbdvWBedTlXg52Zs
	 +kXGggBoJYkT8j1d1dIR6T+XnuYxF3R2BX+TunelDYjEu5VMNqhROdkkprPaozwh4w
	 phb2qY4PN68Qg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F02E954768;
	Wed, 16 Dec 2026 14:48:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 16:47:40 +0200
Subject: [PATCH v2 04/11] drm/logicvc: set the panel orientation on the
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
Message-Id: <20261216-drm-panel-orientation-v2-4-10f900a0d5c8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1150;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+asZ3aKLfl4lwh2KVwWNgnp4sDR8Dlc4ixAwd/5SY8Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqSjrX06SUIhl7Vsrgg17EYmmkRCnQAqUI6uK
 /NBL82NheOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkowAKCRCLPIo+Aiko
 1S7NCACc/BNf1AITZgkmxRBKLoLqJc42j3dmhe7U6QPY5BueAoWKcT8r3zQoZPNLWN1V6wReBSv
 P0z64X16semS5LYy/i84+DKBn65xWbNGoSVbitlZAaRNpc5XwJP51H4c6fNOzQzgatKfIzNfNDG
 9dbadP4nEZJSaD9600oasLNO/PCogt2mxmba/MWysbd/UHYsodZoU38qkV3SRFn4nO6K+enioFW
 mCJ6pjOBVqVkMbvxcqS+C+72isdwIO3H+RO9fqCUlduOyFaKr5/ShaPH6ETunuYx5QX+fp6FviX
 kSav52Y+i98LzHk0soTU0Uw9/jVr/rMaSJOoGfM0hSh8e2j+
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
 drivers/gpu/drm/logicvc/logicvc_interface.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/logicvc/logicvc_interface.c b/drivers/gpu/drm/logicvc/logicvc_interface.c
index e3cd09155721..1635daad36c0 100644
--- a/drivers/gpu/drm/logicvc/logicvc_interface.c
+++ b/drivers/gpu/drm/logicvc/logicvc_interface.c
@@ -194,6 +194,13 @@ int logicvc_interface_init(struct logicvc_drm *logicvc)
 		drm_connector_helper_add(&interface->drm_connector,
 					 &logicvc_connector_helper_funcs);
 
+		ret = drm_connector_set_orientation_from_panel(&interface->drm_connector,
+							       interface->drm_panel);
+		if (ret) {
+			drm_err(drm_dev, "Failed to set panel orientation\n");
+			goto error_encoder;
+		}
+
 		ret = drm_connector_attach_encoder(&interface->drm_connector,
 						   &interface->drm_encoder);
 		if (ret) {

-- 
2.47.3


