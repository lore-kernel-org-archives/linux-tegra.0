Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187775;
	b=hV+f78b8zrii+lcrNAO0zAxpNxJvlkiK6Ji3+vvXoI7uCampglorLyJcm0QNQDM068iU
	 HgNPHTiZI8ktLIeMAwY5I4x20EdcE925QC8y2/BvzBdCfoS4YfISP+e8xlNzaAKJgIU4O
	 PS5aH7EnFQTDYYiOBbqKOgjRbm7AvblVNVxo9Yxe+vGIb082+feUDpV/mKFC2r516Aa8L
	 GTgXsd86FMINl8DD/TZFotyclvddaJ6iazDbVaLqoXha2CMu49RItUpABVIOvR05hp7zB
	 C5FUvhmLLO7BtPw34ScZGq5QyrXummPnR+8nhHiVMl8wZW+eJRyATa1wc/fd3msOWfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187775;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ZwmHlC3vrdKS/Eme/yj4luxM9O8ANmJ4ij0us8qLqQs=;
	b=ZjP7Y5xj5TXvytTAMlDeX0+gdm0xSlT0lkWv5y4M0fYxMkYU8BA+LADqv1c59xletRWn
	 VCZy+XbKh3ZmA7Dgf7nqtrrWLYtf3dXjxZ7QJ9+6v2obrdGqP4PxZ2O9CkV4faAhOmHEh
	 5glecLthqdIJ8W6z1Bxp0GZ9hrKF4FCu9DjrghwiduRvjDtMq80F+xx6uvJtp5IdCGKyP
	 Zz3bbqF4zfgwbdwmu+XKCKKaXjm2FFKxrCliOESZHl51kF4m6qrUsOJjVhhTWm0gjCEWN
	 vfaUO+vnbaHUsV6W1GFdfcT1TazCsQj8vMVVXCesqf5BrkOW+5RXALbadmafN86nh7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SW+i6pdP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0E6606A31A;
	Fri, 25 Dec 2026 08:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SW+i6pdP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3679A1F000D9;
	Fri, 25 Dec 2026 08:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187774;
	bh=ZwmHlC3vrdKS/Eme/yj4luxM9O8ANmJ4ij0us8qLqQs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SW+i6pdPWVqBZy5nuD3/Cw63OyUe6scp3m/Ikb0EZWBESyHKaKTHa34h3oIj58iIR
	 mWPNF0j3f+iXjyq3fl1VD2A25DI8n5blb16/o3NhK8Dh2s/rV7HdIuBS+z8sDo51B4
	 iiF42pvFDhJmwTTSX9u82dEnoW0pyR0t5a3YSN+UWByF2jyRsyuu1X4exxdWdggVAb
	 MYXxfiXkujEy53PvW23sWceqenUjhD8AIRTRFJlB93tCLJ6WnsXOVYcHJ3b13pALvf
	 g7QTlKpacnAf3VSoUxXT1TJuRw4U+0XQFV09OUID7nOAzFuvEynMxZM7ESmE+/uU9a
	 I7WSK31a3Pxow==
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
Subject: Re: [PATCH v3 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261225-lg-lh500wx1-panel-v3-1-bba2e4f7432e@gmail.com>
References: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
 <20261225-lg-lh500wx1-panel-v3-1-bba2e4f7432e@gmail.com>
Date: Fri, 25 Dec 2026 09:36:11 +0100
Message-Id: <179818777172.33409.10935442278750210318.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-25 14:15 +0700, Alexandre Hamamdjian wrote:
> The LG LH500WX1-SD03 is documented as a simple DSI panel, but it needs
> an init sequence, a reset line and two supplies. Give it its own schema.
> 
> power-supply becomes vdd-supply (2.8 V) and vcc-supply (1.8 V). The
> only user is the NVIDIA SHIELD Portable, updated in this series.
> 
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  .../bindings/display/panel/lg,lh500wx1-sd03.yaml   | 66 ++++++++++++++++++++++
>  .../bindings/display/panel/panel-simple-dsi.yaml   |  2 -
>  2 files changed, 66 insertions(+), 2 deletions(-)

Looks like valid sasihko comments.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
