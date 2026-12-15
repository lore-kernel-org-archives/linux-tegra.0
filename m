Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338315;
	b=oJ24uMtiFztt6T+nH5hxO0lhBxXq9NUfqnVBptdCLf4Qb6/yHYNBTAA+5/u5SkCJhIcH
	 czEu23P5Ipn/1fAFdBOMYsghZOE8kU5J5FsCmGyC7cWmIUzpjlu23ZwBAUjzRs75fP7Aq
	 eAlbU1mD+vmkmuvlI/V2aAahIDSgjZnIGJyeVyX3B92qqrasGQo6zQQPp8B3Jx+DA9bXb
	 mUpdPc2ERgijIyL0x3WiviZdB2Eg2AgkyFUEw+f3fiQIQWbChLqYbYnUfxxZXWu4820Wv
	 BwwY0XCaEPlqGIVDl1WS+75KIb4kZRYp9R4pN/1icP+FQOVGcHI2y+7a0/yoc8FCzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338315;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=3K8qhb3wYdmliM44na7Jnxrn3/0Yy3kRQc7S3vwDPlY=;
	b=h/OLCsQh4Cj2HjCkSe6OD8GVP2ao4AaAsbskKHLxCYnBcjoJRHOuo4yOYjHnx2YDZjkh
	 dqv6QoMUfx3GDJoFdXNvoSplmLmjSTFDtMGnbTkXYQ85wy8m4jKHjgZfngRDwcyAhuopy
	 8y2GumYlLMP7+CjjqMz6PNyegZclnmy4XizLTmempwa42JseeCBsioOmik2WNlwKuq9KJ
	 o29wj7uQLHR5l6WXA0AcoDHLP9WBZ98/ejm2/J6JXRc9R+NAav90wicMwpI4n/7mWJEND
	 OFBFdy/S6KrHQ8NJkGl/Hw/udgf/9C8n2KEf+kOuGaO+deEo0LzmiRH17jRyCKRbP6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxzZEw78;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1ED606A31F;
	Tue, 15 Dec 2026 12:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxzZEw78
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D01F41F00936;
	Tue, 15 Dec 2026 12:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338315;
	bh=3K8qhb3wYdmliM44na7Jnxrn3/0Yy3kRQc7S3vwDPlY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dxzZEw78Z6uJZT4oCcnfHB3lKKYP0od17EHwAn6sSy6sSQ04FOYligy436+pcVBhM
	 eNO815dZhiFPAdoxO1rP/Ekd9Yq2dEWM3Eonf+SmytyJJ8KTUWoqID5kU0rzX0mXn9
	 4n6lesSySTkpLwIBf3cHrsb7s3VmoRolnfvvSAWwb79j6mcK9kLLT4MoOp47HGBiYH
	 aw8nRZet3DHBRMv6WlLyEwsWkY+vVcLffW8u/112WRKR9i2kPPML1reE/k/3g55cMx
	 Y/RdC3+oVmL1e3wF7ksjPiML0aKlOwilFKCrv+8zW565UdpGbzhzdoyO8ORHS4Ox9X
	 FUOAvLtl5UCdA==
From: Vinod Koul <vkoul@kernel.org>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 Sheetal <sheetal@nvidia.com>
Cc: Frank.Li@kernel.org, ldewangan@nvidia.com, jonathanh@nvidia.com, 
 thierry.reding@kernel.org, mkumard@nvidia.com, spujar@nvidia.com, 
 dmaengine@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261120050254.1343679-1-sheetal@nvidia.com>
References: <20261120050254.1343679-1-sheetal@nvidia.com>
Subject: Re: [PATCH v2 0/3] dmaengine: tegra210-adma: Add Tegra268 support
Message-Id: <179733831041.276377.12459678165700651020.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:30 +0530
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
X-Mailer: b4 0.14.3


On Fri, 20 Nov 2026 05:02:51 +0000, Sheetal wrote:
> Tegra268 reuses the Tegra264 ADMA register layout but has ten DMA
> channels, five request IDs, six pages and a different uniform FIFO size.
> Add its binding and SoC data, and derive the shared page configuration
> masks from these limits.
> 
> Make the Tegra264 FIFO size explicit first so Tegra268 can select its
> FIFO size without changing the existing devices' FIFO programming.
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: dma: nvidia,tegra210-adma: Add Tegra268 support
      commit: 239620dbd62bf34838dc56e01c86e2aebe42a401
[2/3] dmaengine: tegra210-adma: Make Tegra264 FIFO size explicit
      commit: 332f882070b8c2fb27aa7cb29c9ad4c38d06fe65
[3/3] dmaengine: tegra210-adma: Add Tegra268 support
      commit: b6c39a6db58091aeeac468547e5767b35095332d

Best regards,
-- 
~Vinod


