Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611803;
	b=lEMd7UaTby8l9eGPyF/maB7EDgBI/YzrSKvwnBDli+DKDPUL9HMgB/4F1GaD+ZTg+Dgb
	 eRdyasfRne/m0ULLJXNc7EKmj4AuQRV9PhWf1/BDi0t1eDzvWE3DpuDz4gMddAOh3gsaI
	 QWdEOFgZfuAqr59NJtCD0XoC33KHgo5mdASB6Hmp1JD/j2/pTeJ6tx9q8I5DoIUZ6MGHb
	 8dWjN124Jo9Dsbo2XgtdpXP3K/NdPBPnmZ84iDmgRVGqi3vdAgKYtWTl4v3CkE46Kxtvo
	 2l5CUvinigj5M9T9gtVceE4KYQlxNHqmFwPa69ZEkVHgE1x7uvb1uhSwWhF4Q26ZZfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611803;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HgqKhzdA7nxO8j1uY5W0Vtj2cjGPmPUM7jqZwU6m8QY=;
	b=TWLThq/NMYqcBmtbcbMs2qEPoW2l2VnOyXMY2Xq0ISLsAgpbeS1W1zLpxIw1DFQf5tOT
	 R1mVCy96fPwo3p4rkNZo2ey4mNkJ2o90fgTbiGBcCf0MdUw6Kumd0YseqTZ3AV5iMtmHf
	 pclpBJURrlFWQZXzykxUl/N3Qle9RnuMQHYoQ3wbEmg26hLLIWxVzNUkn01dKHrKbTJ2g
	 j0+1WIIbnzyvLfagjyDDFeT19JBL0n1IMGfrO8u74z4j0cNSHcgQQjv9ZAPFArePpkGfe
	 pSpO3IjlmSmITPKPH1MzrMArttDR+p7nbKQkBLAep3mYFdt3XgXFq4GkWw9kVZygHhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ggXGPs/a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2723606A33D;
	Fri, 18 Dec 2026 16:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggXGPs/a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797611803;
	b=02VUUR293ev+jVkBKgms8kI07hE5azrG7Ffj/L0TMRKHPvZX2mpCRRmfu6Y7mfZQpPf/
	 cyJ9MRvfoVRD+vMJB2MEdVBmTkkU2IyGSE7yBJx3edUroo6zWy4eoFqziUEvX2LAi8Zgd
	 4dO8Bb81NbsW84OIkl4o31XY7/6biQHeTGR3kGhtE5iKLfPEkreHNdub7F9harM/VmS+M
	 2nmtRsrtyQvOOciJS5WGRA+hf1t5e0Z0ZUWUCkfCQU2cgycja+oAq3KMjWe9m/Qxu174j
	 DPbS+pBWBudRTizP1+zocXn//4qu2/KvWv8Z4LuQ3GM67ZATfJbRkp1vUmOwXP9mj1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611803;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HgqKhzdA7nxO8j1uY5W0Vtj2cjGPmPUM7jqZwU6m8QY=;
	b=0qHxX1Adr3qBv446hoZErf+K0VeLESJQ4S+hrEq3MWSRbr8M04tYKW8P3V+tVn6ze2RB
	 TMx7Mn4EEbvwdkLSGtY9YwZCEjjN+AHZYP1d0yN9Kx5jHP/kdq+3qjU8acx38A7xnKdyY
	 EWjHguJd4bx06GuyFPfd5b1p1D6bkSs/ZQTiiOQOTb9K6jqDRFSXgoH1sVB+v/+6uaYub
	 OHiNIZ5DPVqdRX5zvrvpBP8X1Di24hD1us6AeTLyzbbvMxcJEZan7poCArktjT9ROQdAB
	 ifi8xDH7rniHHIdmwEnTx5LGq8pMrRT20aepylPaWFfSV/I7UP/C6S6WH83PN0i41PQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D3F01F008B0;
	Fri, 18 Dec 2026 16:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611803;
	bh=HgqKhzdA7nxO8j1uY5W0Vtj2cjGPmPUM7jqZwU6m8QY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ggXGPs/aAgnpDEhmKpmuy3qERBP245f8kE3aCFsAgJk6tSBKlZ9w63r3ejlQ40wcE
	 ynnXiZRo6xfbf4+EWEMvSsvJFKFT6bNplIKzsXxvCvB6n5Auy3y6w71v1JzCPmzDct
	 5xxIvOq93A+RTHugCJDVgYADUigzdCHX2qU7TmngcnQrU2tpFXxL+d1FE8rwOefeBR
	 CyQyZzNpjWRUJosbHbv7o9Lz5wP0TchoQ0kKQzSSztoB9KdRMF8KqeRpM7AVa3v+va
	 Y5hRR4bJmMC6BpqRsIx9N+rI/RA5P0c5RjjmT+qJF8zGXYdIVc31GS9w4HuOCaJAZB
	 OHarlcQTeHMlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB366553DD;
	Fri, 18 Dec 2026 16:36:42 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 23:36:43 +0700
Subject: [PATCH 3/3] ASoC: tegra: machine: Add the SHIELD Portable RT5640
 card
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
Message-Id: <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com>
In-Reply-To: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: Thierry Reding <thierry.reding@gmail.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611800; l=2579;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=nFyWx4uTJMZN1+uH0yIB7bmSy+s3W3DV9KerP9rsr4w=;
 b=2a6nCt+VWjwMCJfVV0zQsuY59c9DmWY6GutTBLxNkMDQlSzVHy/crCf1CItdtnAdBix9RRxg6
 3NkXHitYECHBswCaT+pPCyzFTtXCL0K9XEbVEt1DuTVu3T5JumOVHK3
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The NVIDIA SHIELD Portable (Tegra114) has an RT5640 for the headphones
and two TFA9887 amplifiers for the speakers, all three on I2S1. Add a
card with the amplifiers on the RT5640 link.

The link is limited to what the amplifiers take, 16 bit up to 48 kHz;
the RT5640 alone goes up to 96 kHz.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 sound/soc/tegra/tegra_asoc_machine.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra_asoc_machine.c
index b73a6fbee70b..8db63bcacddb 100644
--- a/sound/soc/tegra/tegra_asoc_machine.c
+++ b/sound/soc/tegra/tegra_asoc_machine.c
@@ -904,6 +904,39 @@ static const struct tegra_asoc_data tegra_rt5640_data = {
 	.add_hp_jack = true,
 };
 
+SND_SOC_DAILINK_DEFS(rt5640_tfa989x,
+	DAILINK_COMP_ARRAY(COMP_EMPTY()),
+	DAILINK_COMP_ARRAY(COMP_CODEC(NULL, "rt5640-aif1"),
+			   COMP_CODEC(NULL, "tfa989x-hifi"),
+			   COMP_CODEC(NULL, "tfa989x-hifi")),
+	DAILINK_COMP_ARRAY(COMP_EMPTY()));
+
+static struct snd_soc_dai_link tegra_rt5640_tfa989x_dai = {
+	.name = "RT5640",
+	.stream_name = "RT5640 PCM",
+	.init = tegra_asoc_machine_init,
+	.dai_fmt = SND_SOC_DAIFMT_I2S |
+		   SND_SOC_DAIFMT_NB_NF |
+		   SND_SOC_DAIFMT_CBC_CFC,
+	SND_SOC_DAILINK_REG(rt5640_tfa989x),
+};
+
+static struct snd_soc_card snd_soc_tegra_rt5640_tfa989x = {
+	.components = "codec:rt5640",
+	.dai_link = &tegra_rt5640_tfa989x_dai,
+	.num_links = 1,
+	.fully_routed = true,
+};
+
+static const struct tegra_asoc_data tegra_rt5640_tfa989x_data = {
+	.mclk_rate = tegra_machine_mclk_rate_256,
+	.card = &snd_soc_tegra_rt5640_tfa989x,
+	.add_common_dapm_widgets = true,
+	.add_common_controls = true,
+	.add_common_snd_ops = true,
+	.add_hp_jack = true,
+};
+
 /* RT5677 machine */
 
 SND_SOC_DAILINK_DEFS(rt5677_aif1,
@@ -1216,6 +1249,7 @@ static const struct of_device_id tegra_machine_of_match[] = {
 	{ .compatible = "nvidia,tegra-audio-max98090", .data = &tegra_max98090_data },
 	{ .compatible = "nvidia,tegra-audio-rt5631", .data = &tegra_rt5631_data },
 	{ .compatible = "nvidia,tegra-audio-rt5640", .data = &tegra_rt5640_data },
+	{ .compatible = "nvidia,tegra-audio-rt5640-roth", .data = &tegra_rt5640_tfa989x_data },
 	{ .compatible = "nvidia,tegra-audio-rt5677", .data = &tegra_rt5677_data },
 	{ .compatible = "nvidia,tegra-audio-sgtl5000", .data = &tegra_sgtl5000_data },
 	{ .compatible = "nvidia,tegra-audio-trimslice", .data = &tegra_trimslice_data },

-- 
2.56.1


