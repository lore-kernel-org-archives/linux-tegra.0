Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810977;
	b=0hBDEzPLibb94lba8RjeFGrHYskwNYdHfLGmboD3rcnO5drDifTCKnVGKQf91/sTSopl
	 LK5IA3qvusazMZpE3VldTnx4HfEoWWvlrF0VnYOw2FtGbFJy4ge4en8+CXOFRikMEtCNs
	 hT4HhkLgkjJ/aGK0jIx3c1cr9H480/nZpDUyXt28qYKVrJa29kl9+snoF4TUKrwVgLptx
	 Cfglo9a+oOV4VMmNtTE+1PvfegvSWNYKtO0qgBh8u/KFR85Ui0Z4LGJeVgUOm6ZENQwYw
	 A0YRI/loDFCgd08bhDwfKsA9InMHeUo0wb3udsHTK2GaUC+4kYCD/isNcPgQi3Aq1Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810977;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Z0zCHik5zLaP1dVS2w6e5PsdMs0yRyw1d67u1fYFgCM=;
	b=gWs6+MWgcIJM6VX/p4IvRRq+hOsE1rX3vk1sqMWeIVKDfwcZE3GPG3IZpLe4TineMC0n
	 EoPifwbPgSV4uHEGYVHry6y2aXJMDj6aZLYLyUeRHr+nlSC6o0hqzmoKaFhj7vHgY7+Am
	 1mz3WNIy+E5TOXYdEaQZaY+lPpLFrQUUUj2KYVraCd3Ks03yYHwS0OUGUWDUQQjNLPx7H
	 jz/i3GA4wMm/PUczVuKf3LrUNthrScLCE6RGIXkWNNcnflEdFEe3vEb26Gkt6BiShgKYw
	 cUjqFc0J08ABF517Fza+UWd4TDXEltTnL3wDXdHAVqjXjV/qPl0iyGiV9z+Tz3kFjRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqSgzAwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB2F606A31D;
	Wed,  9 Dec 2026 10:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqSgzAwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00E91F00936;
	Wed,  9 Dec 2026 10:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810977;
	bh=Z0zCHik5zLaP1dVS2w6e5PsdMs0yRyw1d67u1fYFgCM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WqSgzAwcJtgxFtwVUNL8IsJnjxhzeq5hOKpqQQAU5YtP7LT9jkpAMIUFx+ONEmy1d
	 8dZAwTQixPJDf99AKqfu/+XYL9Ar6JKakmju/6eXMeUGYmzwxlOI9O43umNDoRCPYV
	 e5CKpjLtwLMhvtGVR7GMVlhuaBoP1Sfp7Q36UxUJcSG5ppLfT3xa8zyNdV8nj36hlU
	 GIPJCoGlNFyiwL6s9JDBUgrAifqOukMT3yLUqqn76h8wnadR+DCY9ojBsYyDRZhx1G
	 gBzzjpNCUPm/5p9dT7+zGAfBCj13wtuVDCCqIcmYFLBHIvVbmSU6tAtP/XXQ3NyVSt
	 dOr8BY+z+dvzA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Aneesh V <aneesh@ti.com>, 
 Benoit Cousson <b-cousson@ti.com>, Boris Brezillon <bbrezillon@kernel.org>, 
 Christophe Kerello <christophe.kerello@foss.st.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Grant Likely <grant.likely@secretlab.ca>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jean-Jacques Hiblot <jjhiblot@traphandler.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Joseph Lo <josephl@nvidia.com>, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-tegra@vger.kernel.org, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Santosh Shilimkar <ssantosh@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>
In-Reply-To: <cover.1796203994.git.lee@kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
Subject: Re: [PATCH 0/8] memory: Fix Critical and High issues reported by
 Sashiko
Message-Id: <179681097284.84286.5119020817249720926.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:09:32 +0100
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
X-Mailer: b4 0.17-dev


On Wed, 02 Dec 2026 09:33:47 +0000, Lee Jones wrote:
> memory: Fix Critical and High issues reported by Sashiko
> 
> These issues were reported by Sashiko.
> 
> This series addresses all open Critical and High severity reports in
> the memory controller subsystem, rebased onto mem-ctrl/for-next.  It
> fixes a devm lifetime use-after-free in of_update_property(), timer
> teardown and re-arm races during suspend/resume, child depopulation
> ordering, REQ2ACK bitfield and divide-by-zero bugs, AMCR bitfield
> shifting/masking, __fls(0) undefined behaviour, and stale invalid
> custom_configs pointers.
> 
> [...]

Applied, thanks!

[1/8] memory: atmel-ebi: Use non-devm allocations for of_update_property()
      https://git.kernel.org/krzk/linux-mem-ctrl/c/4ac6fc45a6295ef639fb4271f13b6b6418c156f4
[2/8] memory: tegra210-emc: Stop timers on suspend and prevent training re-arm
      https://git.kernel.org/krzk/linux-mem-ctrl/c/f9b16112e9b1eba14f7572c61a4035c2a67fda77
[3/8] memory: stm32_omm: Depopulate child devices before disabling clocks
      https://git.kernel.org/krzk/linux-mem-ctrl/c/830695c2f589b6bd56a32ae32c4dae3145099d7f
[4/8] memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
      https://git.kernel.org/krzk/linux-mem-ctrl/c/6ce17de330cb9de9818ef0922c45b1c176f71596
[5/8] memory: stm32_omm: Avoid division by zero in req2ack calculation
      https://git.kernel.org/krzk/linux-mem-ctrl/c/36d97e4777f672d9882f6b09141e6f301b23b490
[6/8] memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr()
      https://git.kernel.org/krzk/linux-mem-ctrl/c/5f0dfd303c9f0c5d6e6efcf9681272f6e063c15c
[7/8] memory: emif: Avoid __fls(0) and underflow in of_get_ddr_info()
      https://git.kernel.org/krzk/linux-mem-ctrl/c/f438dda7268b822caae9f1b2824082d8d663cbb1
[8/8] memory: emif: Clear invalid custom_configs in get_device_details()
      https://git.kernel.org/krzk/linux-mem-ctrl/c/9e21906a85bdc79ede434a30ed77f5c42613065f

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

