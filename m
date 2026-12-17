Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496764;
	b=OeLaHh6pQAm+YMaO224SzYa9GZDYXGudsJOfWN5QPWH9ur8DVsATeooC7b/rY3eZ4UMe
	 JUG3m8QU04g3JKY2ZZM9QhhmbHw7ZYyhJwbANeAXL8xqeEAgOFGGoU9bbNCeut6lOaCqH
	 MsIpcu3D1IpinRZzrE89IECXHAPTLojfK8bqcgz/2xXP1ku5Jviq/BlIF+MHIWHa5txFL
	 IMqcS+TzG+CQYe25Ca2jU91Ppq2pugiulX9NMoT6v9umyFGwxddE+aEH5CR7EK1kNFz/a
	 vCg/QZXl9t/t9V3Bccj5zFfWoeAExHxOEx4INWqjEs8ecdWjvW8IxUlkHuQ/xuhoLSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
	b=PZaHF/McTHz4B9txV/ftGIVCSlhYv4sdHGeUzk9ZxJPqS7nrjvn15skqu56qX3lVj1EM
	 0YcbYtBJ/9nlxRnOp532GJKApEoqyaao7011lLqpiXYxTgqI/SStZqknt6/i/KRNnJOw9
	 fNSeFDiT2IKZhqizEfK3jgiCYv/21uX92o0u1xWHlQmkGgaAKTzbU/eSwrAEe5qSo8qzt
	 h0A9K7dPAhJuAGNLIh5y4HrZmTMS05p1yZCyHnujcz+JUjrXsH5ke20mn5RwQyMHkq6xj
	 bpb0ORmpjpeTuFhPGLG2IpQ+2mUoL7oaw9P1q3ic/zL9oYRCASlQj5H5MhPaOeQ9vlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z2GgLbGQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A56F606A6AB
	for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 08:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A56F606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z2GgLbGQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd81927addso3871005e9.2
        for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 00:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496762; x=1798101562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
        b=Z2GgLbGQxzG1ecvs6pGhxm8QAlZV1dYowcnl6mWsOhItJgjRlGRi74O1n//2fXdAzQ
         eOwkg56hNYb27QTAsRY+z1zr5BMCn5RCsjkrvJnIEZr0DU5nQcw+FDInLsP06ju/CH98
         6zZLKQ7BoQHbCmJ3FY5jNNJSrtmdvxWD7xQpgSIe87UYdGfYXj5WPC9x6yOOcpIIqM/y
         3ikOdUYySkn5IH09F9943n9VJnOENgbZYO7ZdHdlWsul9wADaiFSW8d2pe/hvTvl8rfC
         cfq0ohfSxglwQJ9pDHam3CW69HVaQa/sSkzCt3QoI53a4bZrjPyAHmHdR6FkvvB1qaCZ
         EFkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496762; x=1798101562;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
        b=Bthc5oz8j842z1UrAUb4bFS1avOjTICPJhSfJW6Svue5MVHeJboEsDgbGZgXvHf5jh
         2s89MET3NO4WsimtQHjI760T7wsweq+qYCbsys5XUE5EXOfj7GtedMy6VK1Gwgo32Oq9
         Sm3kN3KUZie1CTgWxTN1FDsJU7eKtf7AkUoZbrMjg4Q6ACZh5GwBCCnxldYKnzqj3kaE
         1uINEDXd8E/ut4QYcm4o30td/18OJSf8QOIXrTU5xkZ1NqmJ0yxXw2dpnKM8fzFhlj+L
         oBcqxZL2YDHPGr65/lH3T6QSi2xYUnJ9t1zK73KNmHTYzAerz74CT41SzGqJIRxf46kp
         gyZQ==
X-Forwarded-Encrypted: i=1; AL+hErF/QMzaXqV7ADRXu27e8sBa6W1uqFM7rVY/1NWWKCcA+5W0rcs5Y4B7omRm5fkftfIa6EQg+oJxLGIgFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEclwK/zFMrgmJ2/ECQw66PB6OHwGRv0y8sp6rB8O2iseB3ui7
	tXRqrYPOXOpLdItPZjSJRJBjIKgQ8o5zIdF9VTfXlvmiVVEorIElTrSiaDMFdB3JpO0=
X-Gm-Gg: AZFdTZetLB2lZ4MFzICjDpzR0vW1Q2zdr9AwRCdgN86JTgfNc5Rb/j7ZnpV15KpFqVp
	QpB7aRLFBVhEyLtUvGxpm/R16agf3dEZeRq40ppw5S+64xxPD21m5Fmsx+GhWqM5HgILiRoGwzw
	lrdPcVQIUpHEQbfvx8yE3E2WhIpMOJG7IcPP7DyO/s1mo/ZNXjWGRuVt9fo//wgbw8o0pUPmLq7
	O6PfS/fLWSSZTrsK7gV8Wg/qYW0+M5+Q2a7otnPrrJS4jrwMy9iGFdQQE7Ni0nymKb1nAJGnasG
	qQbJ5PThkNTW/o5SYxw1eQYoz1oN+PVcoHjyuol4t3h2YsQtfumym0mSGUkY8kzeKFKLpizwrJB
	BSOVxJofZJSJmmI4jNKK2/mQEPQf7y81Qo9EpA4/71Q0a7n7rSvSbO1pI2qwHEpbgRxg4VAuB1d
	u07MtJdTxhwYI8gFE8r6izLa56hzNoWDRg1ASTKK8q3H7woz7NHfEoVu2CIGXlHXZcslTQDMp+c
	UlyOf+jSYZ+YzHw4IEuhYDthYZw2SZyf0PpBUlXp7xR2P4oS+AYRPO7qCt39yfGZ1Dt+S79e9u4
	CQAoyMh8SYdFma9zA3V4Kqu7E9CiDppWtM4CWItaHG2Oma9XnIMWbaUAuYhxOt8rQeXjn53UBkS
	G/z8pONMZurtoV0TUEPjsZXxnEKnhiw==
X-Received: by 2002:a05:600c:4e50:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bd9e0fc6dcmr20290535e9.35.1797496761773;
        Thu, 17 Dec 2026 00:39:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm200497265e9.9.2026.12.17.00.39.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:21 -0800 (PST)
Message-ID: <f753d73a-159c-4960-b5b1-49c9e1c32af0@linaro.org>
Date: Thu, 17 Dec 2026 09:39:19 +0100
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
Subject: Re: [PATCH v2 10/11] drm/panel: use the orientation from the panel
 core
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
 <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The panel core handles the "rotation" property now, so the drivers' own
> copies are redundant.
> 
> ili9881c keeps overriding the value for the 180 degree rotation, the
> panel performs that one in the hardware. The -ENODEV exemption in
> renesas-r63419 was dead code, drm_of_get_panel_orientation() never
> returns that.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/panel/panel-anbernic-td4310.c       | 14 --------------
>   .../gpu/drm/panel/panel-boe-th101mb31ig002-28a.c    | 19 -------------------
>   drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c      | 16 ----------------
>   drivers/gpu/drm/panel/panel-chipone-icna35xx.c      | 16 ----------------
>   drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c   | 16 ----------------
>   drivers/gpu/drm/panel/panel-edp.c                   | 16 ----------------
>   drivers/gpu/drm/panel/panel-elida-kd35t133.c        | 16 ----------------
>   drivers/gpu/drm/panel/panel-focaltech-ota7290b.c    | 17 -----------------
>   drivers/gpu/drm/panel/panel-himax-hx83102.c         | 14 --------------
>   drivers/gpu/drm/panel/panel-himax-hx8394.c          | 16 ----------------
>   drivers/gpu/drm/panel/panel-ilitek-ili7836a.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9488.c        | 14 --------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c   | 14 --------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9881c.c       | 21 ++-------------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9882t.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c    | 13 -------------
>   drivers/gpu/drm/panel/panel-lvds.c                  | 15 ---------------
>   drivers/gpu/drm/panel/panel-novatek-nt36523.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-novatek-nt36850.c       | 15 ---------------
>   drivers/gpu/drm/panel/panel-renesas-r63419.c        | 17 -----------------
>   drivers/gpu/drm/panel/panel-simple.c                | 15 ---------------
>   drivers/gpu/drm/panel/panel-sitronix-st7701.c       | 14 --------------
>   drivers/gpu/drm/panel/panel-sitronix-st7703.c       | 14 --------------
>   drivers/gpu/drm/panel/panel-sitronix-st7789v.c      | 14 --------------
>   drivers/gpu/drm/panel/panel-visionox-vtdr6130.c     | 16 ----------------
>   25 files changed, 2 insertions(+), 388 deletions(-)
> 
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
