Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293531;
	b=knRJEnUoG62F4JooHHoMcRwRaEzF2rz/f2rHqhbnqkIGJ7adX40OHVy9cdpkVD1MTr8P
	 6jKJvh9SqFKZNzJfAKe3KoH22fcU4hCMBXID9OujCTR1JVuu4rhBBSo2Tu2zhpgWq5qQ6
	 DdHiCKC4PL1coF3ryqRWabwWMzQ4a+f/DsS1ltFghzdH8Wybb9A64Qo4waVfvZ8mnD20h
	 h+M5PenbOnIxzfG9rSmfJWaEKGeBS6zutE+25UPHLoZL0SMlmumZC1oKj1wk5/yepXd6u
	 KAo32a8Fw3GafgzsE3DBL2kCg0LOcxpYWFS1Rc9jJewc5pN30sdGZnBk498rYGREoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jxnu/0JQQ5KFVNEga1f8CmP/78itcNvO1Ps/MzeJ8FY=;
	b=mPIl9ZXkn0CjXnAVG1wvDPxxVGBqB55/Cbxob4O9gwc8vDKXBh+2iZDyVnoxqVeCRndh
	 rXj/9jU8Z5qfMFgQrPQmNFNiwOPql7ZkUvFYASCxEY82LUpkSWXSsdTix5uZ1Y1odGMI1
	 cdPM03styvWelkk5W5PC5E9w42oGMiKQ3v7t6lViD3ql4/ubelSNvRMGC/AEAm9dsok6r
	 rsLr8XNs0fM7vpnoWU2KqWCMaBPGFxFmJ4TLWiCBfppoiu0128hRC+eAUmthUlufuDqFA
	 5VWnBfxIC9nupWebhG+XQEoHKU1qRRTH9VM5CWni3tjtXZwYS+62hyjSqLKzQ1+tmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZmJT16d;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7083E606A322
	for <linux-tegra@vger.kernel.org>; Thu,  3 Dec 2026 10:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7083E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZmJT16d
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491971ac844so12288498f8f.2
        for <linux-tegra@vger.kernel.org>; Thu, 03 Dec 2026 02:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293530; x=1796898330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jxnu/0JQQ5KFVNEga1f8CmP/78itcNvO1Ps/MzeJ8FY=;
        b=AZmJT16d6rZ9dmR/vMvQUusqouxRnkfJOjcGQOADNMe6g0i8Ysgu6pbRtVp0rWJvwC
         un4W0M3l4GyqaciJnmAdNE86lTK10KsfN23qQHrvpeVDvC/3DBhFibhvuLH7fLdixXXc
         hYQJNMsldF+KPaaduBqEv/wK/vJm+++px3OLksHp4ugrFo9+MtEMHb0IWtwt+xX6ueWf
         Rm1WapWlzXcrFkRxYEspdjmmyWBGzO5ldy/7T+P7pU8+UiRVoQMAN1m+ndzpOsRrFEI6
         anVN/0atKb2S433plaqcmFHPy487u36TXv4L1MjqnWztoo79Yjg6jCw8X0EXO5aH+o9Q
         M61g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293530; x=1796898330;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jxnu/0JQQ5KFVNEga1f8CmP/78itcNvO1Ps/MzeJ8FY=;
        b=DGD+zGxQLCt8juojKgHdTUD9sh2vfxtitCSgj4oYnu/3RuQU+XhlO9oOIXV/i2sKG1
         TT3RizCzlWr4NwhA7+XJNsTEKxvazTTh0ob3TMiwcWn+HGjXY+5nBn61eSsuXo5q5sAv
         TG8wdXmJkKKXLVN5ZEIrOdImnEjJgxnu7Ct6armsBL1qdUPMqtHsoTtkXufg5MSA3uZR
         +fwZYMrh3Mp4Iw2YtclOMGVdLHs3D/A8IxvmbwoqB6rsMK6VMwUEPcTYv15+o5FGPXXI
         8AVu5cBSG/Y831YpF6EDrDgVo42dqaed+UTnZu+jdkB5xqINRCnwL4uMlLcpAGPI7s2U
         CTQw==
X-Forwarded-Encrypted: i=1; AL+hErH7dmJBgWMN1LvtYtbgd48smCNnV9w6MTX71XCBw81xdOl4h388GfY2G1wS+TpliczKtLAs1mzqpGGJdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tqP4hzRzJg0+Rt7AfbH++Z2yHK8mgS9M1AhDvSpb89P0k+YGZ
	SfaMcHvsIZD0Ri+/2eUfHYzt6Z2Zqrj64JLxLbhGBWdkM8ITQbEXmRUA9uVguTA/wwA=
X-Gm-Gg: AZFdTZfSqtvV4Cn353kgQtp4Yo794vNFhepYE89BYwO6ZQ+qiodM9Z0TwSiadfgcWo1
	n++jNQqaqFI9FxxT51hcGUxSSIKn+BQhrwHPvfMusrd0cZjn4igOSK9DQoj+2/83gXeFe0QsSR7
	y7V3VIERvltQkviF8NpU4LJZpaTwFqrNitVjuHdD3zXm5ye5PHcEZMB6s5QgBU3O76SYmyYWLdV
	Ca87m2PAD6P1KAJwtej5Ds7JflKvxpZ0pHg2dT+gyEbuNsiQ134RsroyDKsWtQq5+LintZ0wOrp
	MmEhWxO3EfkX/xGuWz+aFoj5x09+SAO648uxVbxjntD5fw4+Rarf0RZVmn14IbMnG0O6pd+Oovo
	4Ki/kBT5NNmo7nHNWV5Qx4zftYAFkjbh54lfcv7anVS88IsVQHut+TGYiVJpb9/fPqSNOGzPqox
	BvwUqvqIZS0yiy0YUKaLJS4I3kLySxJnodpwOa/lEcIeiQo/UrTkVwEI4MdoAxAwCkrVqb6MG4X
	Jpv+tDNCedOTi24tOzNPz9Ue3dyfSEoUksp7ibLSAlCVC9eVPofj7dnl5Vjw1TiCMeiN60vnwK6
	s4qMppQGhIalByYn6IWZNw2cjyu/nhQJdXBRueR+gnw4NJYry4DOwclMBllihamw6LdpwlQT8Bz
	gzk/0ClxC
X-Received: by 2002:a5d:64c8:0:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4abaa976b7fmr77658734f8f.5.1796293529739;
        Thu, 03 Dec 2026 02:25:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm83812432f8f.3.2026.12.03.02.25.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:25:29 -0800 (PST)
Message-ID: <530c271c-1854-42b2-8149-751a885a73b9@linaro.org>
Date: Thu, 3 Dec 2026 11:25:27 +0100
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
Subject: Re: [PATCH v9 04/13] drm/panel: panel-lg-lh400wv3: Convert to use
 MIPI DBI bus
To: Svyatoslav Ryhel <clamor95@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-5-clamor95@gmail.com>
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
In-Reply-To: <20261130114155.72920-5-clamor95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 12:41, Svyatoslav Ryhel wrote:
> Switch from a generic platform driver to a dedicated MIPI DBI Type B
> driver.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
>   1 file changed, 15 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> index 557bcb6f2ca70..6fe9654a7c3e8 100644
> --- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> +++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> @@ -6,16 +6,14 @@
>   #include <linux/gpio/consumer.h>
>   #include <linux/media-bus-format.h>
>   #include <linux/module.h>
> -#include <linux/of_platform.h>
> -#include <linux/platform_device.h>
> -#include <linux/property.h>
> +#include <linux/of.h>
>   #include <linux/regulator/consumer.h>
>   
>   #include <video/mipi_display.h>
>   
>   #include <drm/drm_mipi_dbi.h>
> +#include <drm/drm_mipi_dbi_bus.h>
>   #include <drm/drm_modes.h>
> -#include <drm/drm_of.h>
>   #include <drm/drm_panel.h>
>   #include <drm/drm_probe_helper.h>
>   
> @@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_supplies[] = {
>   
>   struct lg_lh400wv3 {
>   	struct drm_panel panel;
> -	struct mipi_dbi *dbi;
> +	struct mipi_dbi_device *dbidev;
>   
>   	struct regulator_bulk_data *supplies;
>   	struct gpio_desc *reset_gpio;
> @@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
>   ({ \
>   	const u8 d[] = { seq }; \
>   	struct drm_panel *panel = &(priv)->panel; \
> +	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
>   	struct device *dev = panel->dev; \
>   	int ret; \
> -	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
> +	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
>   	if (ret) \
>   		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
>   	ret; \
> @@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
>   	struct device *dev = panel->dev;
>   	int ret;
>   
> -	priv->dbi = dev_get_drvdata(dev->parent);
> -	if (!priv->dbi)
> -		return -ENODEV;
> -
>   	gpiod_set_value_cansleep(priv->reset_gpio, 1);
>   
>   	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->supplies);
> @@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
>   	usleep_range(10000, 11000);
>   
>   	return 0;
> -};
> +}
>   
>   static int lg_lh400wv3_enable(struct drm_panel *panel)
>   {
> @@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *panel)
>   	usleep_range(10000, 11000);
>   
>   	return 0;
> -};
> +}
>   
>   static int lg_lh400wv3_unprepare(struct drm_panel *panel)
>   {
> @@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel_funcs = {
>   	.get_modes = lg_lh400wv3_get_modes,
>   };
>   
> -static int lg_lh400wv3_probe(struct platform_device *pdev)
> +static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
>   {
> -	struct device *dev = &pdev->dev;
> +	struct device *dev = &dbidev->dev;
>   	struct lg_lh400wv3 *priv;
>   	int ret;
>   
> @@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
>   		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
>   				     "Failed to get reset gpio\n");
>   
> +	priv->dbidev = dbidev;
> +	mipi_dbi_set_drvdata(dbidev, priv);
> +
>   	ret = drm_panel_of_backlight(&priv->panel);
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to get backlight\n");
> @@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to add panel\n");
>   
> -	platform_set_drvdata(pdev, priv);
> -
> -	return 0;
> +	return devm_mipi_dbi_attach(dev, dbidev);
>   }
>   
>   static const struct of_device_id lg_lh400wv3_of_match[] = {
> @@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_match[] = {
>   };
>   MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
>   
> -static struct platform_driver lg_lh400wv3_driver = {
> +static struct mipi_dbi_driver lg_lh400wv3_driver = {
>   	.driver = {
>   		.name = "panel-lg-lh400wv3",
>   		.of_match_table = lg_lh400wv3_of_match,
>   	},
>   	.probe = lg_lh400wv3_probe,
>   };
> -module_platform_driver(lg_lh400wv3_driver);
> +module_mipi_dbi_driver(lg_lh400wv3_driver);
>   
>   MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
>   MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
