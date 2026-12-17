Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496790;
	b=XYkvUNXXpcc/iPQfpUAO6tgN8rrp/Wk/KlYBPEEiR/f0ts4LM4o1TDNDIvPQh6Q7vqI1
	 w0n/v+296QzNuQyzEkVmIg8X/H2ITtEqJvNGyZLrGaP9isvOpZKcONss3hBhi0fq1gyZX
	 q7Md8AlD2efhaQ4RNAZLnt0K8NTIHcDGxXbRIzI0LvExSEbv9XZBQ+cOFVydKU5TkhM68
	 dLGiL6G69Eb48rmpJkrQV4snw11ixTFYGpuaXxrlQqpako+5T1jkoDINNyB70krGmYRn1
	 rLkBV92elBwrnqbmLuNUsnBwLLMof8+taz5z/0RoTXin3SDiR9r9LUJlqngEhws+Ogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
	b=o3X6gNAAnkLIkmhC7BAlQxyoopHb1AmL3okCwveek7f+rr948J9V9WeTyfuGGyoYyBPS
	 e5StIenLoNCGnSYimPlDQlMYsMio57UI17L4Bb+xzVSGFglvNYDl87XsCZ84BpTFWlI+l
	 K5/NxuHci9vuwrVPJhUnmuxhCPnpkv6utjtD/rotAEtJDtFD8i2hUnlWbWft1GCcIfNqM
	 CSBFAcJWVan3IOB74WQBiMUKQa4mo1RJjb5/udDbZOPZZCMSkmSjVRcfii+gBZskVNnPZ
	 Jayx3dNeLPQjwijBvCxVlKw5eDEX13Qoj1VNxnOjao9OvSk028UkLHkXhkL39oC+PGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sa13yLsG;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9A9606A6A9
	for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 08:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9A9606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sa13yLsG
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3088365e9.2
        for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496784; x=1798101584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
        b=Sa13yLsGDwZ2ElKLa/WKrnj+FXW8GYKBezc5uO8HPAx6TdZX/SPbq8yDnFg3Eh1LKL
         jaG8KDityUiIsB0DZLmRtbLSLaHBRK0YgBVJf+hSl9Uy2H6/iYJURBbrKS/4ck+KDqpX
         Ou3YzIb9hm9JcuZzr6UxzxIEVYkBGDK/TBfYpiIorqp0lt4vAI0GzLZZsWnwRTFUnMxn
         M4BHGi1sUD7rlnZK/pwaf+N6okX1tRBeR9XpFKQBvsBiKouO4RHkeuJkwnc1gDeI7P+y
         UvFjqUAQ3vmRJMidTKbGO2tIUIPBz/bMgVYny35OpxP/huRUnpFBjzC2UOLxyMvx0/RJ
         Uf5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496784; x=1798101584;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
        b=LAO2akSCYeVbvPwzwE+81QuTMaZphlm/EmiRunPnNyRzaQywJGIC/T22GHHZjZKPob
         p+tpdgjy+21Pvv7oGQQ00ZMkG/W7O04t5TIRqTB/N/0MJAi5fuRPKdbD95mhVtKSLZUT
         MikG2W4Y5VQWk1Wd4gkMlUHfoJ11w2UdpGt7X6xi9RQXrOL6xr00eTfvTiOKd1kvWl7G
         gNjgmQGAdntJEOL4u+D/JERM9a5K5NYO3Szew8ghr5rCtk0c7JQ56iMiv4y7tC5VP+3J
         zJsOOCrGwXCBPEYjRN9GCY2ogX18tlW9ohEaE8yHOkUw/c3BIcq17S7hzW3ne8Jl4+5T
         lsbw==
X-Forwarded-Encrypted: i=1; AL+hErFLJIkIjJ3ClSHugl6DrwRS44dTtX813bO966qiqz+XpwZChY0BuEIXHESz+9doB+gAMEti0hVjXAOFjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOL+Es2HJYq7AFKktvz0w0GznBWY7gPMy2HAdDx1h8J6kUtFPL
	FS28BQgqp5l2TFnmZ1fct3ZJzFsP/ZgGG4cw6BnIp1v2ST1eUaxKaaIcP50v3jQ08+M=
X-Gm-Gg: AZFdTZfSQYK0GTslKL/LIUjYDVCuE13wIUNEl2P7htLrfGOdESPYRtZwoFxx4/x49WF
	YSLRnY3Ulaa5uEMD8GbAAi2b9tdYWrsikCANmP0y+ab48kND3EkJ38YKMA4/27hr9m5jT8PD5kf
	XR2EkZwEZCFC9PXZf2p6nf2BHr5aov6uAcz6+jkGreizf6JIrSP2q19eQ2Oe6vCyMqLMKpluLtX
	sdVV8qGUvsOHEMYkaeLdbkYmQYzTqvttLw2/Rxzc974mxqFWYpvgHg18vOsaTDvl+qPUov6TNy6
	ynz25NF7SDGNJeNzyEaCW2KXC/ufSWNYHouYU7ubE48HB757/RQLX0lYMwCGUG0JZ6fFJ9lkYKF
	w7DmurLPL7yue5J4BuuAEPCszBN1mFoni0j8s3Qpd+j/uSh+zRtxfGhXGuPQyyEA0wlO6I1Z4Kt
	OR/sVv4Kam18AEFbIlf9nhSgsGyI3GUu+JnKEPii6xNFFVUi63bwWx9oZv5LpZOas0XEBz3stfG
	lzf/+NE5WXcSEBQBYsqG1hIjB0Ar5txFJ6MhkUvz1laRO6rR16E0RoY0OASS7QyhaQAGUM/qa4V
	9PMZ4zVGW4r1DOO1I81hPCNgNKSCu2p6QS2A6qi21ZiFvpjE4EGNxbIZMC32PVBe28mr8iOP/7K
	5XypxItelziLGZP0ilEmlO6rCf2gNWw==
X-Received: by 2002:a05:600c:4e54:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bd9e0bbae2mr18213825e9.16.1797496783385;
        Thu, 17 Dec 2026 00:39:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93496beasm73472345e9.5.2026.12.17.00.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:42 -0800 (PST)
Message-ID: <4a019e11-3a72-4af7-b94e-9569b87afc90@linaro.org>
Date: Thu, 17 Dec 2026 09:39:40 +0100
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 01/11] drm/bridge: anx6345: set the panel orientation
 on the connector
To: dmitry.baryshkov@oss.qualcomm.com, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>,
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>,
 Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>,
 Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev,
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The panel is used directly, without the panel bridge, so nothing sets
> its orientation on the connector apart from the workaround in the
> get_modes() of some panel drivers, which runs too late.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> index 0cff9ff0265a..9baa1c446f59 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> @@ -525,6 +525,13 @@ static int anx6345_bridge_attach(struct drm_bridge *bridge,
>   
>   	anx6345->connector.polled = DRM_CONNECTOR_POLL_HPD;
>   
> +	err = drm_connector_set_orientation_from_panel(&anx6345->connector,
> +						       anx6345->panel);
> +	if (err) {
> +		DRM_ERROR("Failed to set panel orientation: %d\n", err);
> +		goto connector_cleanup;
> +	}
> +
>   	err = drm_connector_attach_encoder(&anx6345->connector,
>   					   encoder);
>   	if (err) {
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
