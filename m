Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657871;
	b=A3RU2nY4uT/n4zuBBssBsaozYUoLgC2VHRUSY18CfjaYM2rqv+05MUR95jBtJX65jked
	 UmJtw0wuulwyWRkkb4VAMqKohwvv0huCFu2mgkTsXoo/kQHl+iO+GCS8DJ+9sHVXRKYfI
	 Cwdt2mUQvNxG3AnlAp5hbxnkrdMP78KXHgIOZTuzdxBdKqIUF5Jui8gxZS84oz3VEklRT
	 EmgGvjykchq71CGrVgH0xpJGc0ot7Tz3NIbGwprspIgQ5ZlcNmprr7TZHMWRSvgLw27V7
	 XZ0gcwMtOAlQ+/awl0SmFLu5qC1bb6Z/XrLyyM5IMMTASyEa44I7/4gthoN4eTO8UKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657871;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4BmUQUgTjjsZWRkFAI6Zg3Hl1Iid38M6x4PFksEEebo=;
	b=0NpAEUO1lOh+e5Au5wkE1gqPf16XumJVZ60zNGU88koFtJwbbEPOxseZ55lsRgqXjjf+
	 FELfVF5+qnap09ACPU9tGE313klvZXWF6PJKFsdWcartQ810Mi1hQDUGxK+2/2r32CHP2
	 gx57K7R6BpTJcsOriu2Lc18Edcq2JwHF1vbEF0pQ087rht15E61QWS+kaSrVzHj5olffZ
	 Yx6Vsq7qVFnxP9Cq0g60MT6H388ZTa+8MvA4CirJU+xFIatT2UP/TtNcht/pS3msMhqAm
	 gzJuh00ymajZZlrxi1o2sNFbln5BEKXebsOLcOwt3CkrpO5Lv4F6T0QRDZcRrxAVlGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPRSdQYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752E1606A31F;
	Mon,  7 Dec 2026 15:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPRSdQYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198071F00936;
	Mon,  7 Dec 2026 15:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657871;
	bh=4BmUQUgTjjsZWRkFAI6Zg3Hl1Iid38M6x4PFksEEebo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lPRSdQYgH3BK15lDoC0smjbwaOvJFNjhTjPVxHj8RgPwLU6KwjhvQniPmm398X5Vj
	 1tDX3Rfa3Zua8QVMi/+E6pzfCY+T/KhQKWL+51rc2gwCNh1LZ02u3jxBpBWyZqXEFE
	 0gfsEtEexramRvxcQVUOsYNxNwFRSy/GSrozfs6tiZ8W1sun4afjwfGjntY8jEBlil
	 9J6L3ueojymDuTtteJ643MKUJFEyrCTJogXb1lp32qooZdBKkXQpOcrPnTDVU/v/+I
	 6iD55FBC7poDKWO7cO6vM+wjjx83OUH6YPRlq1XwraPVTPwuS+Ox82KrgFlAWta6qe
	 Wt3rp/N0p4bhw==
Date: Mon, 7 Dec 2026 09:37:49 -0600
From: Rob Herring <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org, linux-tegra@vger.kernel.org,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v2 4/7] dt-bindings: display: tegra: Document Tegra114 CSI
Message-ID: <20261207153749.GA474919-robh@kernel.org>
References: <20261125112613.237333-1-clamor95@gmail.com>
 <20261125112613.237333-5-clamor95@gmail.com>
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
In-Reply-To: <20261125112613.237333-5-clamor95@gmail.com>

On Wed, Nov 25, 2026 at 01:26:10PM +0200, Svyatoslav Ryhel wrote:
> Add a separate compatible string for the Tegra114 CSI, as it has a
> different programming model, uses three additional clocks, and does not
> contain MIPI calibration logic.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../display/tegra/nvidia,tegra20-csi.yaml     | 37 ++++++++++++++++---
>  1 file changed, 32 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-csi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-csi.yaml
> index a1aea9590769f..6296f3ab1d0ce 100644
> --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-csi.yaml
> +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-csi.yaml
> @@ -14,6 +14,7 @@ properties:
>      enum:
>        - nvidia,tegra20-csi
>        - nvidia,tegra30-csi
> +      - nvidia,tegra114-csi
>  
>    reg:
>      maxItems: 1
> @@ -24,12 +25,12 @@ properties:
>        - description: module clock
>        - description: PAD A clock
>        - description: PAD B clock
> +      - description: A/B lanes clock
> +      - description: C/D lanes clock
> +      - description: E lane clock
>  
>    clock-names:
> -    items:
> -      - const: csi
> -      - const: csia-pad
> -      - const: csib-pad
> +    minItems: 3
>  
>    avdd-dsi-csi-supply:
>      description: DSI/CSI power supply. Must supply 1.2 V.
> @@ -121,9 +122,35 @@ allOf:
>        properties:
>          clocks:
>            minItems: 3
> +          maxItems: 3
>  
>          clock-names:
> -          minItems: 3
> +          items:
> +            - const: csi
> +            - const: csia-pad
> +            - const: csib-pad
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - nvidia,tegra114-csi
> +    then:
> +      properties:
> +        "#nvidia,mipi-calibrate-cells": false
> +
> +        clocks:
> +          minItems: 6
> +
> +        clock-names:
> +          items:
> +            - const: csi
> +            - const: csia-pad
> +            - const: csib-pad
> +            - const: cilab
> +            - const: cilcd
> +            - const: cile

Keep the names defined in the top-level and just limit the number of 
entries in the if/then schemas.

Rob
