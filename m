Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093090;
	b=f3uYMmDr2jny1GhMjsWdq6npkdxS4Z0ieq1CDPSKIWUqH5S5QWiDkR23BU4Li5QQWd4h
	 taPka+5rlGnR34S3Ggrfm/eFzGBDp3V7mXXT5xb7+FP8WT6yUX4WAZQzXC7jD00a36po9
	 oEZ9hIyNcrPJ3d66XtvefsNOR+FiA28r5GaNibMJf2R9bUkgRc2v09dranXVxEO83Z7rY
	 RqjD9ASErZmLJLkyOxmk4bZZeN6X/HRi9dEcomk0kfa3Gx/GsLba+uc798FP+kmFl5k8r
	 c1yLioAZ9bxJaE9cw230wrTGg+XqA9ny/bB0vVgVNRxWMiOSAd6YM2G11f3QKEIJwCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093090;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LsmfkjXaar8cXo/WnM5s7oD8b/7Roselr6HK7rtxOik=;
	b=NtCPb1G7iYtlsOPmVU6DByYyjuFN/djOonB0f9xPsjD1eBmBmuHs2D1fItz3tVk2At/Z
	 BP2S2msfHJ7ZN7t3MB+74LrZpyonl1/BTkGRNlry+XEbd4Ra6fefTB/sCDVjJHtQxuYlM
	 hM2g84PZZFjrNi1SUrMIQswtkxZSfLKHZnd1h0vbjmmF7sEtg13yyvlPaizba+kZYtvf8
	 o0ZJn2fWxt0Y3RtHopwXnprRiGQAZWl8Cm+/WycIFnXdTXawuOsTrbZ7mb8mp9BLHUkEJ
	 Kh8kvBQMKrr7HAd1c8MPKc0wwI8dQVExYtwPU+ujXezekVXaR/02U28VfRIARvh0I/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feBBxYlE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967A4606A32A;
	Tue,  1 Dec 2026 02:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feBBxYlE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA11B1F00897;
	Tue,  1 Dec 2026 02:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093090;
	bh=LsmfkjXaar8cXo/WnM5s7oD8b/7Roselr6HK7rtxOik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=feBBxYlEQFEPwcNrpinaRDC9cXZnDyRip7SzRiIX6hkgDKL9oTm5JyTqhEh5SagjR
	 zzWeZRg8UOLwoHmIydaYOOv9gOA8lZBPEmIByOd/zsuUq433ZR8SPAG0nu/aV/1+n/
	 iyZrmP2Np8Y9XjzC4okZWSjJtkPkJy+VI7soyzRdNWc9jtSNtlg00/MX2WI8HL9Yrq
	 JKBU97rPgOP86HzvNHA4RxREHFTiXgwxhx500Ur/hjTrM+mXW2I3zO6YF6kqH8unoP
	 GNXQScXBuab/1GCeeCWrlXu/GDiZLEllorGTVKZDAT2QKSp8QacuzVGIEC/LdvhBVZ
	 p7GCu/sWolFfQ==
Date: Mon, 30 Nov 2026 20:44:47 -0600
From: Rob Herring <robh@kernel.org>
To: Jon Hunter <jonathanh@nvidia.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Nagarjuna Kristam <nkristam@nvidia.com>, JC Kuo <jckuo@nvidia.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org, Thierry Reding <treding@nvidia.com>,
	Wayne Chang <waynec@nvidia.com>
Subject: Re: [PATCH v2 03/12] dt-bindings: usb: tegra-xudc: Add Tegra238 XUDC
 support
Message-ID: <20261201024447.GA3994443-robh@kernel.org>
References: <20261116-tegra-usb-v2-0-42efc03a9700@nvidia.com>
 <20261116-tegra-usb-v2-3-42efc03a9700@nvidia.com>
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
In-Reply-To: <20261116-tegra-usb-v2-3-42efc03a9700@nvidia.com>

On Mon, Nov 16, 2026 at 03:24:00PM +0000, Jon Hunter wrote:
> Add a compatible string for the Tegra238 XUDC device. The Tegra238 XUDC
> is similar to that found on the Tegra234 device but only supports 3 USB2
> and 3 USB3 PHYs compared to the 4 USB2 and 4 USB3 PHYs on the Tegra234.
> The XUDC binding only defines which of the available PHYs is used by the
> XUDC controller and the Tegra XUSB pad controller binding [0] defines
> the PHYs that are available.
> 
> Unlike the other supported SoCs, Tegra238 controls the XUDC resets
> directly instead of using power domains. Describe and require the
> device and SuperSpeed resets for Tegra238, and keep power domains
> required for the other SoCs.
> 
> [0] Documentation/devicetree/bindings/phy/nvidia,tegra194-xusb-padctl.yaml
> 
> Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
> ---
>  .../devicetree/bindings/usb/nvidia,tegra-xudc.yaml | 35 ++++++++++++++++++++--
>  1 file changed, 33 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml b/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
> index c6e661e8915c..99a6322eaceb 100644
> --- a/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
> +++ b/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
> @@ -23,6 +23,7 @@ properties:
>            - nvidia,tegra186-xudc # For Tegra186
>            - nvidia,tegra194-xudc # For Tegra194
>            - nvidia,tegra234-xudc # For Tegra234
> +          - nvidia,tegra238-xudc # For Tegra238
>  
>    reg:
>      minItems: 2
> @@ -73,6 +74,16 @@ properties:
>    iommus:
>      maxItems: 1
>  
> +  resets:
> +    items:
> +      - description: XUSB device controller reset
> +      - description: XUSB SuperSpeed reset
> +
> +  reset-names:
> +    items:
> +      - const: xusb_dev
> +      - const: xusb_ss

Drop 'xusb_'. That's redundant.

With that,

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Rob
