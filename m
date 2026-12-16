Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415338;
	b=GK/LhPHN5UrS6z4AC2T9ffXGLdhtpdq+z1SrBdwUXfWw6crX2qYRpEc25q9nKQ+0xbRM
	 9wN25ITJV6RZ17kjLoGpo6PedmUUapJB9wNaV9l1t9ZdYPegBrK6cOCD3DCiG03IAwdYM
	 bIvYYaEXb0I3+lp93ZagpEGH5TD+EDujy/K/w3D+6ibcDc60FwnVd2/txn11+a8lLd+ww
	 gOoctlZ3PGH/A7NaYO16bh7xv7A2zqP+eHbRhTLa9r0N7fAY8cJz7cnZAPGm5m5KY4jFl
	 1Ao4HFDBgqP10I3qg2ZW9/gKjd0vpT2rFzfeJB63DX9O4AGGIRp/NWMHAxRrILw0a1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415338;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=n/g5X++Yb8xJ43wzu2jmsVVSHxqQ6OVcEjQ02OUoioQ=;
	b=jzZWYPdZ+W2CvkYZ35K4nyDupZn9pa0ygnRxLISpRbDWv5iyePzYgwK38PBS/3oIw1tk
	 fOEasCsX8GkbHR78wu5GY4KxKaoRPcIPEI2je7kWUtriIUsfuMISvxxi0BgQFJo+0qTsK
	 WnguQ4XGq8HyG3tAuP7DlGtAZxqsFDNn6Oj4n4LJyAamMm7VmLPeGyaRWfhMJnxvfU75O
	 syS+KPcnXIGgxCy/pdQmc7gfVqjedCDc1Uud/CuW1O7UKLRbd0Es+Kfe8n+nrnr8uPEQR
	 iuaXoWUK1cDptwMHHCl5515Zw625YEwSVD8V4z23pMgdduDmZeQTYqBhtU0qY/xUTJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL6ajVGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759D8606A320;
	Wed, 16 Dec 2026 10:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL6ajVGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503DA1F0156B;
	Wed, 16 Dec 2026 10:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415338;
	bh=n/g5X++Yb8xJ43wzu2jmsVVSHxqQ6OVcEjQ02OUoioQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AL6ajVGiX5q+XLx16fyS1ORaY8hwYNE2RNJJ7eOt2rSO6jsITtWRo9tTa0Cnuk/xY
	 Nnyp2ECC10+hA2BWoIrmHszf06ChJnTTbcScWwn9zV8KdO1yMiwTPLmzsVFXwhSk7B
	 +/YxxHg59WY7cCq4YrauLWK5oLzvC7B+hJKrtEPJpcuHnG1ngB+0Wbqdc+PM4/4yi2
	 mUoyU4wqCNBPgV7RqMfUEVeC0AnkJ88yD+4Q60nQoZbCdoKbuVmD2m8wTO3kh+XIau
	 qmGe773njXfjYveA9oqNwshKoAiMITpFpsiIBxNai1TFp0phnIhLoNW4zK/qmBRwm1
	 uBEAM9QAaBVfw==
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
Subject: Re: [PATCH v3 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Lyude Paul <lyude@redhat.com>, 
 Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 Aaron Kling <webgeek1234@gmail.com>, Diogo Ivo <diogo.ivo@bootlin.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-nouveau-fuse-clk-v3-6-9985d8d6ced4@nvidia.com>
References: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
 <20261216-nouveau-fuse-clk-v3-6-9985d8d6ced4@nvidia.com>
Date: Wed, 16 Dec 2026 11:02:14 +0100
Message-Id: <179741533463.27955.10520770394334168404.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 12:11 +0900, Mikko Perttunen wrote:
> From: Sasha Levin <sashal@kernel.org>
> 
> Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
> ("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails to
> bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipset
> (5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
> 00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads in
> nvkm_device_ctor() stall until an asynchronous SError. How often depends
> on the board; one board fails on every boot.
> 
> nouveau powers the GPU up with the fuse clock gated: since commit
> 24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra fuse
> driver only enables that clock around its own fuse reads. NVIDIA's
> downstream nvgpu driver enables the fuse clock along with the other GPU
> clocks whenever the GPU is powered. Do the same: take an optional "fuse"
> clock and keep it enabled from before the GPU rail is turned on until
> after it is turned off. The clock is optional so that device trees that
> lack it keep working as before.
> 
> Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
> this patch, the GPU failed to come up in 27 of 109 boots; with it, in 11
> of 291, none of them with a garbage BOOT_0. On the board that failed on
> every boot, 38 of 40 boots now succeed. The remaining failures are
> mostly a register read that stalls until an SError; wherever the console
> shows when, nouveau had already finished probing. Such stalls also occur
> without this patch and are a separate problem. The Jetson Nano, which
> shares the Tegra210 GPU node, still works (24 of 24 boots).
> 
> Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>

IMO, your SoB implies that. We do not review our own commits usually.

> Tested-by: Mikko Perttunen <mperttunen@nvidia.com> # GV11B
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
> ---
>  drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |  1 +
>  drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c | 22 ++++++++++++++++------
>  2 files changed, 17 insertions(+), 6 deletions(-)

Except that:

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
