Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153029;
	b=NOGjFxEmgdYR1DlR2PimyLrZPwivx2VIWofF8WWtZ2XHbedPSsHv8zaFquSy7sJmuRGF
	 gexUWnSEVJ+ZpA9yge88lXRYOQKjmKMRxLQ5FAJUjJFUNjGWGJNY4wXXFYUBXxrM7r0OT
	 UC8vktqqKcbhUk6XSnNd+WfQaUS1V/5nZECid8mPTm0jVpt61zZMft5+fMo9ogK/Q4mkz
	 snleWQNnDNHczHQ57NslY/vSyRUPoWzZqSq8khMYsr9ka1Lq5utirZAvBR61cAaMpPun1
	 k1lCXUN6kUJnrnB7WbQUA/D3JQdb4xiNwwuiNNdVILmPPeKKUpkyCSBm9uV/yCe6zPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153029;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=c6vaYD2h9DTGXUqXipyG8kUW6ARKwz8hLJmhey3paE0=;
	b=NhiwbH85M5+NGdkuLPTU14EsPBmdK1tQXNbOyOpTl3JBBjyH6imw2sqNMpXx/KO8Cgdc
	 4mnIkFK8q2Jld8gENj2htdAjyUunqvKCdtFEF95kei5gP0/nEnRK4s4XeTo4oLCds1osG
	 ikxHGYbqfrKJ1QQ61feSm/2YKys0u/c3BLIJvUtfU1n3G/VebfK4qHfgtFJZGhChqAVHP
	 jlmWZl+CkgoEH2SmCE+WVOLr8qdg/8uMk+JckuoaVjWvrU6mi3IAUb2ufT++qPCeEBj+E
	 xnbIppwnBe5fGtPlH+G8w15huAAPBvV58UzSjw6O5PWDZtdC47Oi0KEbU7zJTBLJCNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+tF5Poq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D29606A327;
	Tue,  1 Dec 2026 19:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+tF5Poq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153028;
	b=ldqA6FhEW9UqWTO/9kgcKoGmEa0qxeoTSzUXYfWq15AgbLzwbKrEMHMzbM8wzxkYVKlo
	 fT99SFAt6YTzUsLJngPJ4hKor6FkpTSW+U2spOSk5buwvm0v8gtYl1uB+MCNjFMdXQBwz
	 bhG+4vde6V84BYiEWHAMS5hDo2KpOoc39AV1izULIH8rxndpQOLTPd0WqkjL8ezQ32p7Y
	 j6njRo6A2ZFgbe5ZW8kW4JnnMNGZdhku6cOa5KiDp/9/9U4cjxmrdJG5ke65uwOzRTLhC
	 Vwhyi1bujmNk9Bwd93fBo8QQsrQXGYg2dd7kpyu/CWm+rTJeeU6rL7vCignYYfI/mFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153028;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=c6vaYD2h9DTGXUqXipyG8kUW6ARKwz8hLJmhey3paE0=;
	b=mom5lSzQxkfhgFDWcwem2JMiHCTKziHrSDlfCKL4iZrKP7dwiu3jx6sp1eTAzlunO0zZ
	 qQlAnZbJcKZjpAqgrXNXY5IKjW2rZwxqlEV6yPZ1vfL0+kcj0UVPrtkR0rMWqfymjcIe7
	 W5zuS+FNEvWdin7y6fN52YWIYoRrHij6rHWlAem5AP7pMo3rfWHNJEEPxW1sZpwQRUYor
	 fIYZJ2iCRdHeT2HAvXaIqpGXkqHsqKwD/mDHPlbxUiJjpJjJZARcXEpcRM2RmWAwBc81R
	 KetDugApJghEKFD3D2HytQ/f1gILJTTQEWF5Y4cBsgaTVHcee/0MRTiB+S80OLvfYFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A0F21F00925;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153028;
	bh=c6vaYD2h9DTGXUqXipyG8kUW6ARKwz8hLJmhey3paE0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=V+tF5PoqUHXiIKFah0SeXYkUq3IRchJwRe5Qnd90xIfWb/SF5Va1tMv3OPv3cpDKc
	 VceNgmLrKjKPqL72Rq4eCttX20j+sWY/IX76+MxXHuYIb0VUK2yF0x5wAhPTqzMtGP
	 34EzV/7FtLhZVC8y82OUiQcT4SARvoz5NKDBuYgonPZJDxteLP76Bbf9zqS3nm5A6Q
	 Vcz2gPN+t2DKSfpdIdtZiDLfjP+5QcviUGB2UueMn5ARNqJXMJDBUz1V5SWZ1conge
	 xKOkMVWlAwwuAgJEdv4D7z42PJEmDCVPllA3j5bsEKlY/CG7rHKylMjUaZ/6cK13Ze
	 EguMOphcQdirQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 289B54EFCD;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/6] ASoC: fix error and remove paths in several drivers
Date: Tue, 01 Dec 2026 23:23:31 +0400
Message-Id: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcpORtoI27oq4iHNss0A7fSbCKUv
 btVj9/h/yuYFBWDi6tQ5KWmy9wQDg74Eee7oA7NQJ66QD6gUcZoC+NTjfHIJ5F0DgP3EVqTi4z
 6/v2ut79tS5Pw+p3Avn8ADpRaFXEAAAA=
X-Change-ID: 20261201-s2p-asoc-misc-3c5eeb91dc7a
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>, 
 Liam Girdwood <lgirdwood@gmail.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-tegra@vger.kernel.org, 
 Wentao Liang <vulab@iscas.ac.cn>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=1832;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=pnJuP26eUbWWNOka+6Fq006lImXrvr0woEfaV2frx4s=;
 b=/C/T3ga2pejREnuE2ipkH+lPhpI+VGF9NcG04o8DtdSWeWthNFASxgb00RaIRYnBO6iaI+q/T
 35kZlYzWAnQBo8O4gtYk0GAEC/bpWqyfLHIVNflk7lGAv3Fi/BWaPZm
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Fixes for resources that are freed twice, left registered or not
released on probe failure and unbind, in bcm63xx-pcm-whistler,
wm8903, mxs-saif, rockchip_pdm and tegra210_ahub.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

The mxs-saif patch also covers the error path fixed by Wentao
Liang's patch; only one of the two is needed:
https://lore.kernel.org/all/20261104024048.1508618-1-vulab@iscas.ac.cn/

To: Liam Girdwood <lgirdwood@gmail.com>

---
Arina Kharlamova (6):
      ASoC: bcm: bcm63xx-pcm-whistler: Fix dma_desc leak and double free
      ASoC: wm8903: Use devm_gpiochip_add_data() to add the GPIO chip
      ASoC: wm8903: Free the IRQ when component registration fails
      ASoC: mxs-saif: Use devm helpers to register mclk
      ASoC: rockchip: rockchip_pdm: Fix unbalanced clk disable in remove
      ASoC: tegra: tegra210_ahub: Depopulate child devices on remove

 sound/soc/bcm/bcm63xx-pcm-whistler.c |  5 +++++
 sound/soc/codecs/wm8903.c            | 17 +++++------------
 sound/soc/mxs/mxs-saif.c             | 21 ++++++++++-----------
 sound/soc/rockchip/rockchip_pdm.c    |  1 -
 sound/soc/tegra/tegra210_ahub.c      |  1 +
 5 files changed, 21 insertions(+), 24 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261201-s2p-asoc-misc-3c5eeb91dc7a

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


