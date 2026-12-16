Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432490;
	b=t495G3NhLkck1SNkD7y/pn8ojG6GP8mtOJPO5NKhG/RxWrs5f3Hzi8UhMDosCY5+iEGR
	 OyvcPa+sz/0FyVkIAGdaMK3pmVTVcKeII0FrPM4+PkRkNaZM6LKiXa+QPpRDUTvO/vrYq
	 ywFiAuNDqZPNRgq7ZxwQdQPxWf0PzS+YWuIX5ylXLKvVtClpNgcGrpmkKrWYsrkqUtwLS
	 xPPVASCdT6dS7Fs1fejPlZLAQBoXCytyT5B1TDoazBYHD3SH5mgT+Hdeaivq3T4rvKY1f
	 xLA7f3LbCPTnNVMOz/YZHUWBJF8L4+KAz16UGqy2n7NFYwH+deKr1JkrVauHQs3vrhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432490;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y5pmD2R9Momn/UA//MfzND9ZYZS49lZ4d8ezvQZZ8mU=;
	b=KvJ+HQv2InZcFQ5VjvDtSbB16JXoSkUxQDAf1D0GpG6gXnES1MT4V58iH6hJ8GTT/gf4
	 ZH7lMvxFxdKAOAcc2QKUQg0bvwIypH2WpUYV8U/2UVAN09qzXfflN093buEKJdG1rA7e3
	 k95EevHolCKWXsA5ZgeFVspuaB+Mp2JLDwkdGpI3XmA6J6wJCQmMWVHhQBMzBRBQLpLPF
	 5l1mXrB4r/P2dMNvqjjc30JJBfsUgqxK4NIRDsUeBsmAt1D5a2ppG0/uS4u1zSdj+rm5f
	 yCM5gatcT2kwDjLW6yUJlrxWq+glSjA8lHwBsqlontDUJGlmaF4RjiA/Bbaf65QrUcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dzh1LMBz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58CC606A322;
	Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dzh1LMBz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797432490;
	b=OlP27HWofKJ/2/OnXay6fLvme2n5N7lx2b7BSbhS8lJpV2WxKuX44M72CdR1T17GDc0u
	 vO9UaqKBKzJMCpb96byWHQ34ya6jTs/lgasHnsh/5PHWw45YF8J3jeB13QZiCkbY3WT25
	 Dlu7Czn15SC0VXPMgsAJuW1s0GK3KT7uEM9KesNgfn292fbIDB9oczSDddbdM7KyZpo+M
	 EqkVnqV3pchgnswS66ZcEQMZSq/91hpskheNvAGcaVXyqhd5iOAYeix8WKa5GVg1n2J5/
	 b74GWTY7kc9gbveyBoBV7ZeTwbLjI2tzTd9rQgGx+Mvh33W6aPJvYkzbdzroUWtMQCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432490;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y5pmD2R9Momn/UA//MfzND9ZYZS49lZ4d8ezvQZZ8mU=;
	b=DoVUcRrbM1OwCTZerqyjwS1UO03tMlN6WUsFuaRml77MIWxquRYgVTEVy31DDz1bYNfB
	 2ZH3hyCNEoIzIAIqWucUHtKP1MCAG6rSa9Hwos5dBjJRZ5Y5uo0PcTOaWCcWSGGeYs23H
	 OFTS3xn50zlqhIo+CnKB7v1yS5i81M26XaPBu/vtx5JIaO46dVsVesxtQ73T12KNKwcN/
	 w0t0M4tBsPldidKTihrveWXfMSGZDFHad5/zPvIc5DdzkxQEJJ50Oedf73ZPbxLFwI/Sh
	 ymWi4YYwTmgHfgtuwzaJz+GDG1hap7zjI+zyntaNvDeB2/A/jTFfRAp9jxigtre53cA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFE3D1F01565;
	Wed, 16 Dec 2026 14:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432490;
	bh=Y5pmD2R9Momn/UA//MfzND9ZYZS49lZ4d8ezvQZZ8mU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dzh1LMBzK38WePp+0qjsPxshq0S2LaDRX2TGCr0KnmjRVhtTcrPQ8z+uT1dyWPc7x
	 9/uopy1xPxHG3VPMiOq8nYnM84IOyaTk3Dh6YFRWqZUGQLR60+JKEtYrt05XS/z6BH
	 JGtRiWbsZZvqI4qZKVQsGektZcD10bj0CLT0xIx8zfiBcfqQrAyvCoSeNUX2FfonkU
	 17pYqlzqS6oaCOoaiWDumMEWRCXKO3Y6iaGr286ckgxoyqY3/hakDKoJgqpYp6qMAR
	 xxxcxD0oGNleDdeTW7Jxdo+0AtWLTa3fD71LnhUlnHnyjsP5gB1JLrOxOAEQb0j+UU
	 juRo0gy0Z6VZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 44C6C54742;
	Wed, 16 Dec 2026 14:48:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 16:47:37 +0200
Subject: [PATCH v2 01/11] drm/bridge: anx6345: set the panel orientation on
 the connector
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
Message-Id: <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1112;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=y9b5QfiKRZfsyuHAfhQpkrb7QG29//svx4HsfIfsK5c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqShR7UQaMXp/lozs4fw1hNNf5HJ2aEVvuo9L
 3vTRJGsRYyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkoQAKCRCLPIo+Aiko
 1dvLB/9/KQi+U+xNxrvUc+2cRMbhKTFbp13IlWE6EJGEOba/rIxCWQ1FlT4RUlvWn3Oqav0GQqa
 hzw5tYF1NP//7DBygal/+lJlFGN11Gs8AmXIfUFjp3t2DYV1fnZvutRIVflse66tcRJOTeF4L1D
 SVtaO+NV1vk4ftV55YbaXbEDFtKCUXf7vrF5Y5APdjt01nE00v09w0TsLcS3aQDPQgEB/wnGTpo
 b4ELwdyiqCN/ZcM2IL5uULNgo/M9Nx+yNChu8nyjMFU5P4pVA4JWxY0d1hx8/1x2eiOb5LujvM1
 rz1WCIYKLa6rDkwhvdaHTScvMeJOeEZhdh6jgz4hMUq3wDGW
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
 drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
index 0cff9ff0265a..9baa1c446f59 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
@@ -525,6 +525,13 @@ static int anx6345_bridge_attach(struct drm_bridge *bridge,
 
 	anx6345->connector.polled = DRM_CONNECTOR_POLL_HPD;
 
+	err = drm_connector_set_orientation_from_panel(&anx6345->connector,
+						       anx6345->panel);
+	if (err) {
+		DRM_ERROR("Failed to set panel orientation: %d\n", err);
+		goto connector_cleanup;
+	}
+
 	err = drm_connector_attach_encoder(&anx6345->connector,
 					   encoder);
 	if (err) {

-- 
2.47.3


