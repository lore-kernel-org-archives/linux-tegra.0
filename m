Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840886;
	b=XByHeQ3tUo2Kmw7vE97rrDgs0ky58/rrC+88/BV0s3PodNVYraegDdZjBTe7gPNEjoq1
	 Ibyp7o37Q6J+Bmos7lmiQWGv+rM19dDWP29TU3UQ8pjsCTaWV75frpeQEHCAC9nQZAw1i
	 vCbGA4qOsndWakjbNdpP8x6CtYyADsRn2WwUkoAxvrk+CH12FoWjNU6U9xXvH3Ug7OSIK
	 4DUPSoI127w4W5HS5E0kkH1EwutnzcNq2RTUT2Q1FVDYXtZZJIttqDPaj7X009B4gZzKz
	 Blfq6cgtnZ8HxSpUjgQeZrnzW8UOlsKoPkBrqVKZAhbdB1QiimuMDqQvsH05fqszRgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
	b=xu/0A5MTbgbw5iliMADuc7niOmZeDBEDUngmTFjSA3al5GD9dH0ZJ6Fv85OjyR9KUHbe
	 g/MLcDGHa0TzagbDy5MAqG4zMgACx90E294HFp13slQNnmqQXV5euzTXdBaMQ9eucVMNe
	 1CughlbVQJ1icrJtMYybrAlrenRfMLXpo+FFnuZCjCckhbY9sKaqAWVcBZdJv4B/18dqy
	 vZQB7PROm4FdUO8I6H6WGUGQ7es0gqHNJGqbDWhiRFW6tS5SBNRBD2vuBgLcS7BIXNnqK
	 4fUyA4VeBc0Gr3JKk7GPRI33lxQ64+2ylOTPYMW248OaJKujm+uxeRlqxCVSdUfmhTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p3Fp2W2x;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9820F606A335
	for <linux-tegra@vger.kernel.org>; Mon, 21 Dec 2026 08:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9820F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p3Fp2W2x
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35272035e9.2
        for <linux-tegra@vger.kernel.org>; Mon, 21 Dec 2026 00:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840884; x=1798445684; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
        b=p3Fp2W2xrqdgveKFtLbNCjW9/Riv4Hw0ZHtOXYnbemAr/XMuzBn/RFZq7XE/yvcq4Z
         XL/2/EgJFNWPu26MI23TIoFDi3WauLzRPA47+4zrU3hgwd/0yHDJvdnrBvZSHoc2JF9S
         joffN+o39WBvAujbx1JcTwKUd3fhLM5L+pf+KOaN/RfoqL7jpArX+QrXkSrKb/PRikAc
         9XohY8zIE4tOgrCZkbL2HFrXHhKigQ2D/e5FefenpVEBxYZt5u4KlaQj9DWJXV/EDj0D
         UbzfPLTYBEQuBBh8t7HvI53yumqcOVC0Oz0vX1znKtdwGh7yJRV5n6PhMihiPxYFxSED
         xtEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840884; x=1798445684;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
        b=G8tjpbXK7tNwMGOMPeYutaz6HCYjAovIfWV6ONsZeH/ahkKfK7wSUrZffJZdW9G+Qo
         5jTjsDWfbI8MUjdrvH06EmDVMlfRDVV2bthysOMRmn7I+DHtX/BazosqJQ9I6JPNkP0f
         FBoUs9XTw+9x+QSxzHbE5TIadmeealUBpH1ojZ91nofyaIfA4Z1KJCwxIK9ZmX1p+bmT
         pdSBjsp1Wb2wYtjcnuJxjS9M4poMjzxN96kTbBid4esWmK1ZFAJpSvUnWJRrELcEVowf
         v8Np+J2Cneinr8iw7xiwf3kXS2S8c/R+dOX8TxaFnRYqyU2IcMDYTaWSNrtsgyqQ4rGG
         GcYQ==
X-Forwarded-Encrypted: i=1; AL+hErHPYhtIEMMi4jZ7GtTiD+l7PRlqX+L2xvfgVMRVddSSStvK5XIo68W4bJJog5Pq9I7nAuG2x18M4RBvmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUX7KQsiWoDEGDVioapN9D55E3hN3a3GzIFReRXu80gDB1z1kM
	ySzNEdnKY62A4b2pfHDKJcommp4wgUXOnR9AdRSO2Y0KQbFX8XfEvEOf656tKoRHjRs=
X-Gm-Gg: AZFdTZdS8+7IkOChglq0thlw30YCviWv+gc4WFHGzNRKNFcyjWlvCYqtqIGkXfq2jB0
	9JTmBGCca8epUT9WK1c3O9qeMASroBDtTg6NkinDbZNNUzWgqvNwHH1IpkMsfBlgz8gTbNft98V
	ZEaJS9bEdlQzk8m3/IhbhsYm4FUVA/fqPgGoaYJGr60YySQcWKz1h7x8uqEtSU75GhKasw2DnOx
	psFyzMD+U6I7NaO2qz/ByXiEoTFfmNR+PBGNmiOHghwkZnpMXgpqxJ9wY8Qu6KWN0bqf431uI+y
	u8+lRQL+pmx4Er/RtilFcDzCtztY0wZO5exze0GYRRDB25GivSu5E1jEpsPo++jHf+5WKF024qQ
	BMcS93Jnyjkp88EZDOL6n6qcvzYq1LVRPAG3EDu5OmeA0rMK2hd8kZvTgrD0cbz4GN/3gPmQX07
	Z14sIpf0ALIVc22zwuYEMleSEiFtG6GqtvorNhk4ijdIBqqV5999qHbA37PrKPMMkwOTE1X5sf1
	7xOTZiHXL+AI9DZEbj/rnI2OpP7qztMMOcugY8BXA9NuN261dy08F++6WZV5O9jkS0DVxL5zpI3
	3S3elU8+GloGCVYy3M+d/n2uOSEZ9zngdcEKNa/CtkGxgKZs4lOzUWR5vq5IligMdoiUulAHMhF
	T08SmP/pLEMCNQa4nFNBSfU2GWzz4yrHcb4lQbNUlLi0lWDgU7tZ5GGjT8EI=
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdb28c1f52mr101632805e9.17.1797840883973;
        Mon, 21 Dec 2026 00:14:43 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161257025e9.4.2026.12.21.00.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:14:43 -0800 (PST)
Date: Mon, 21 Dec 2026 09:14:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
Message-ID: <ayjfacqcPrXffKNR@monoceros>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
 <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pwdcg74ivw3lyzdu"
Content-Disposition: inline
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>


--pwdcg74ivw3lyzdu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
MIME-Version: 1.0

On Sun, Dec 20, 2026 at 11:55:14AM +0700, Alexandre Hamamdjian wrote:
> +#include <linux/delay.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <video/mipi_display.h>
> +
> +#include <drm/drm_mipi_dsi.h>
> +#include <drm/drm_modes.h>
> +#include <drm/drm_panel.h>
> +#include <drm/drm_probe_helper.h>

Please drop <linux/mod_devicetable.h>. <drm/drm_mipi_dsi.h> already
gives you of_device_id with less build dependencies, so you can just
drop the former.

Best regards
Uwe

--pwdcg74ivw3lyzdu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3+0ACgkQj4D7WH0S
/k7EIggAh1PG9dun4u4zxI8XnsMcS2jwhj9Bki+Y3L+xy9HRTHSD3Rl9zTXC/2H6
KFt2O+pgRoN7vSPWL8nz5UdmsMIwYpFjulP1fbYAKKeG5YpxMvZ838vn8WapU0L/
p0qJPqDHxuB+na5GrsOM/z4DVCaX/0H3x4cPXejxa5iMyGxUgt5s22VT7vr2AVOC
tR8Oy+/igFw4gSEOAGuojsmkNAxaPte1ZYuDx+sl2pNka5YPoDFBVR26MVzB13Kk
WKAkxpysEcHs0kYnIlBxl7chPkn2yiFjuVYCMK1AgkCr+kkl3PhcB6xpjzzBMq17
2kgJtqM2zMt2UMoRbZMXQ2KP9qKwlA==
=eoMe
-----END PGP SIGNATURE-----

--pwdcg74ivw3lyzdu--
