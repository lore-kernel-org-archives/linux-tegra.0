Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047158;
	b=kPJTZMH+TuGdr4r0zDL/X8Nty+sbizQiKUU6uKdgJfMFe/I1joXHJkjeJZJe04tK4zd8
	 ZlV878i7/u/AhyHdye1qgsSG+X78VyeYeGOhqgYdniIuOTVW+BRNX+84IAN93ZHbC6M0x
	 O8g1L7yAqj1RXCiumejqtt7ZY8SIYoV5a5SSGdgMpAyU5z9aMoeJYVWaP3VkCVcmrZ6zI
	 ShWT0WN5X9xckGk3iCrMoCokH+k1hpR6t2kXCyv+FjJejFbB1js+3ZdNUDVUcFX16jibj
	 hAHqYMFtcd8FNSPDgS0BaKRggHimJL+WORFIes+deg9MjKR5JapfXXgHclcwfBeE7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047158;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=OgaOKrCI97TGdp2h0WAoiZ6K14VBjQPB7Xb0TQdCLkw=;
	b=UCfTv/BjXzEJw2TSDICKcm9pF1aaDLBFd0m2Q0KsHgifjKqQY9uF0YJLLdyrfztT8VW3
	 cFwgPIPURXUJpzT1TOwn07VGesjXkAVtEx2LIUSfdnAA+tgqHbgfqAi7NaHB83CgbkmMF
	 NqAphfrHT/0pvq/KxIblrearYxdKrheAgvZMrLj959KLJD2WMtg71p9muN9slk5O5Ojor
	 iSMDotKjNd96UI8gJtRbnmuVfAKp520/9xx4LfAAmz6/EsH5bZmz1LHqQNnxN9vEcCv3m
	 rhwUAKcWzdE420l6ATK2svc04qVgcZAiofjF2uzhDytiU6oVWTrxopACuPpphls/Pcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZI2cuiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21C960A2608;
	Mon, 30 Nov 2026 13:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZI2cuiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559CE1F0182F;
	Mon, 30 Nov 2026 13:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047157;
	bh=OgaOKrCI97TGdp2h0WAoiZ6K14VBjQPB7Xb0TQdCLkw=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=LZI2cuiyA9Vng3IGN76KG6YvsZ0rkqH5kpiKaa4VO2EJ24LavqUEWgy+JcZLHNW9W
	 Sj8h4jjJT2wKTJRzWgbgv1zDaCCX6btubuRtrr/r49806vu7bcyJB7lkJLhR6TmXHO
	 U0yBAW3aRV33okk48uZYwtQAvNUS2nm1x8QTs7TkT/ckwo0jSMhV6rFVcNy04zpSIF
	 buZgmcCZfgpbHgWcYEAcvrxPXpLRBoMHo8SdmH0x6hzQvUs177Vp89CZWECdIpkRfN
	 q5FVuNP7fxxdti1vbokKPFWsZJyhaFsLfwtdrY3E1pdwS2B7ZGtgnMrCV3Sx3e5YF9
	 DUXgqU2v41BrA==
Date: Mon, 30 Nov 2026 07:59:16 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Mikko Perttunen <mperttunen@nvidia.com>, devicetree@vger.kernel.org, 
 Maxime Ripard <mripard@kernel.org>, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>
In-Reply-To: <20261130114155.72920-13-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-13-clamor95@gmail.com>
Message-Id: <179604700463.3823204.4952532391704756180.robh@kernel.org>
Subject: Re: [PATCH v9 12/13] dt-bindings: display: tegra: Document 8-bit
 CPU parallel interface


On Mon, 30 Nov 2026 13:41:53 +0200, Svyatoslav Ryhel wrote:
> Document 8-bit CPU parallel MIPI DBI Type B interface provided by
> Tegra20/30 SoCs display controller.
> 
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../display/tegra/nvidia,tegra20-dbi.yaml     | 108 ++++++++++++++++++
>  .../display/tegra/nvidia,tegra20-dc.yaml      |  15 +++
>  2 files changed, 123 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.example.dtb: /example-0/dbi/panel: failed to match any schema with compatible: ['hit,tx10d07vm0baa']

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261130114155.72920-13-clamor95@gmail.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

