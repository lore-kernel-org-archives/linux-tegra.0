Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155390;
	b=YymiE0VnDdiB5j9vU9u8nQrdGsXBemgEeBtPReMVXDV8T7xyx0YVEKegwRJR0ZVnYvQC
	 4ku8MUDQe9+M1GDV1ZXXV6abTZAYSCLox/rR+liL2lJgtGuMdn9HJcSpbTnyph2KL4aOx
	 znCCtzgDaNpiZLAQjpSF/u3dPUdPNZ1CAbMzMQMUjXDfThxMmCSm8bwczOl+SOEMJ9g5x
	 Iy1fp25EmV0dk1xABoJ+MKVoosiEXoCQDiA67rSkb8oKL7giKg21doIDZfDrFjC93m739
	 REpJLVBS1UNO5R5MV3h78WyXo7ONhrXaLWzl4HWxaUbGvA1DnTeMBBjFYD/NSMtzKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155390;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NUy2uclW8+Pm5TEMiZZxDzYaMTJFLxc1n7av8K9I8jA=;
	b=i4F8EewRtU+rofH/lHyeEPMOs4HJBTLz9amnKvh6pZ/tI/i1llE6p4a4Q44QzhT3ICyx
	 rPdE4d73dcwJ1H9GGtuvIluUme3ezkVCQsw24OOGpKib3q4onqjvQED87U0F6OjQrkbwR
	 e7JaHriHD8oOr5ALrWhNNLBEDhtOuRvwwc7dD2MJhufn9wvn0saH/H6U7rIAgcZFv6+Wz
	 DeIEkyqQonhAM3s110RtKvIW9T7jjLLGR3z5TFieruze+BX0LgUorHcn7sPB8y5qottsJ
	 QVIdK+kQRMPQtiqK7Bxa7di83JKJhESWNr/vQ0DIp6pt4vEEas0XAwrT7VpKkm/iVyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzisRhs6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25336606A31A;
	Tue,  1 Dec 2026 20:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzisRhs6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AB731F00893;
	Tue,  1 Dec 2026 20:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155389;
	bh=NUy2uclW8+Pm5TEMiZZxDzYaMTJFLxc1n7av8K9I8jA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mzisRhs6V5amN5s5kL05tPoR4TW5RzOovH/OwTbAJ+2NV7Kpz0Gy51aDXbN99Dgdt
	 DT/yqoMoCX50gImuC/HvTSNlWM8l7V0ze3pL/+W/v1au5egzHMqHWcTcDb8vH1ZolO
	 G1jTfcDWLunjAmYWRqngP0lnVFUytofXBhZOl5R+t1NQQpjurF/3OGk12Jcarpp5XX
	 2BauLQ/AAzdLPO9ZPFZMBoKpNL7EIgB/BJNGFJmBcxChE4eKjdtI6v92BT8rdJmqcH
	 wwHUrwSv4t7QKOL/BWek/ug7S2JjwaDJdfCFRXarjlWQesNZm1QlPFuQk83Sjv57YP
	 ksOdmoAEoG2WQ==
Date: Tue, 1 Dec 2026 14:03:07 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Prateek Agarwal <praagarwal@nvidia.com>
Cc: Jon Hunter <jonathanh@nvidia.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org,
	Prathamesh Shete <pshete@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v3 2/3] dt-bindings: pinctrl: Document Tegra268 pin
 controllers
Message-ID: <179615538617.3042691.16527455843099578206.robh@kernel.org>
References: <20261119065249.2425224-1-praagarwal@nvidia.com>
 <20261119065249.2425224-3-praagarwal@nvidia.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119065249.2425224-3-praagarwal@nvidia.com>


On Thu, 19 Nov 2026 06:52:48 +0000, Prateek Agarwal wrote:
> From: Prathamesh Shete <pshete@nvidia.com>
> 
> Tegra268 contains three pin controllers. Document their compatible strings
> and describe the list of pins and functions that they provide.
> 
> Signed-off-by: Prathamesh Shete <pshete@nvidia.com>
> Signed-off-by: Prateek Agarwal <praagarwal@nvidia.com>
> ---
>  .../pinctrl/nvidia,tegra268-pinmux-aon.yaml   |  78 ++++++++++
>  .../nvidia,tegra268-pinmux-common.yaml        |  64 +++++++++
>  .../pinctrl/nvidia,tegra268-pinmux-main.yaml  | 136 ++++++++++++++++++
>  .../pinctrl/nvidia,tegra268-pinmux-uphy.yaml  |  75 ++++++++++
>  4 files changed, 353 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/pinctrl/nvidia,tegra268-pinmux-aon.yaml
>  create mode 100644 Documentation/devicetree/bindings/pinctrl/nvidia,tegra268-pinmux-common.yaml
>  create mode 100644 Documentation/devicetree/bindings/pinctrl/nvidia,tegra268-pinmux-main.yaml
>  create mode 100644 Documentation/devicetree/bindings/pinctrl/nvidia,tegra268-pinmux-uphy.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

