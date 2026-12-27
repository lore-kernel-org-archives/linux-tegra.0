Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341262;
	b=jUZCl2Lzzj7EH2NAzwhya01MtKfhQCOTi/F6dMSoZbKiMfoYD7M0adUBXJkZewpJciCH
	 +i7WF63mNa+hpe5nvnj/URTCof4bmrQkiPHzNKO4bVbmR+yhxAPoMmTuXp4NuK7cCqC/L
	 2pNYlGnHKXXI/ZyWVgcRXiUqlD2+UyOEhRwcpZP4OmeSUEeHGVqkL8ztR6+gTzb7EtT0B
	 3qXrrKzUsqoH9r0gvUAv7NCxqYlP2K9WVx+/fwC5VtKziOMbcRkJMZTv9S3fHAVYIPPIZ
	 Aqp7mP5jZg/YO2AS8kzg/gxtmsHceOYk1wfrgl6YDJIhevZkjxz/V8an2JICVy0sW0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wdPxoLJ79966WOC+xflAMQNlpLDXrCdCfZCcvTSr9e8=;
	b=Uneprrpp6PG/c3eaOKhJKNtSimMm6z5CPnJl+aLv5uFB/UG5DcqVnVdeB+R4oIbp0saV
	 1YNxTEAU6P7JiPosyp5BRG7tr6UEmiDN7+U1gCeVEAaPaQ9J2iNIVlL3Gu/xw3Xc0xlU1
	 1rG21GnLGKLcN9F722zogXpkpy5Z6lP3LKKiEJFqwQUc38zuFc5GDGVzo0zu6XDCq2JTw
	 LjfP8B35PJf471KOfS35AQ13VomkGzp63UW6ao+BVIejl0F9MuOEnBwKD+i5bNfPz2GCE
	 hSCzOZNn/dztcclOFV/sX+pE3+JabmD+mlqcZyr+7Ec+Rgb4mlHk2q/0lV6FWcbAStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3BgzMrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3B4606A31A
	for <linux-tegra@vger.kernel.org>; Sun, 27 Dec 2026 03:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3BgzMrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E611F000D9;
	Sun, 27 Dec 2026 03:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798341261;
	bh=wdPxoLJ79966WOC+xflAMQNlpLDXrCdCfZCcvTSr9e8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S3BgzMrNVzuadYqxfqCYhCLzmHzXAMxpGkr1tNLo8mvqehwRjWBNM5wXTbmP9BmDw
	 thZMWDGtTe54HZ4UsSHkRXuNZIzj8/iQWrWDhl4CgEryNUxCHyuA/1GJP+JuH/tfSX
	 efgsKZiv3yzz/WKiye2iuEy7hvnnOebNKYCSnyIm3iFtL9mWpk8Q6j3Sz4fpd+pRKW
	 DF0WPO+VaU0TfHPbSWZgXGf30W8sI+5CprNn4OdfRbw0xaGd4N4ajJhuZyaHOqvco8
	 BzU/nLmKeG3UvrwyiPqOGKXZSrIeUyt5kkARdBWlNc+IgAAsVJn07VHvaE01QuH57J
	 TG4fhWMvi7w/Q==
Message-ID: <sashiko-outbox-289341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] thermal: tegra: Add Tegra210B01 Support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: linux-tegra@vger.kernel.org
In-Reply-To: <20261226-t210b01-thermal-v2-2-83203ec6dd89@gmail.com>
References: <20261226-t210b01-thermal-v2-0-83203ec6dd89@gmail.com>
 <20261226-t210b01-thermal-v2-2-83203ec6dd89@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 03:14:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thermal: tegra: NULL tz dereference for MEM in
  soctherm_thermal_isr_thread()
--

commit 3229836c9ca4bb56cf703047d9173a3f29b8882d
Author: Aaron Kling <webgeek1234@gmail.com>

thermal: tegra: Add Tegra210B01 Support

This commit adds the Tegra210B01 SOC_THERM configuration and OF match entry,
omitting the MEM sensor group and adjusting sensor timing parameters.

> diff --git a/drivers/thermal/tegra/tegra210-soctherm.c b/drivers/thermal/=
tegra/tegra210-soctherm.c
> index f6e1493f0202f..b4f2c7837fd69 100644
> --- a/drivers/thermal/tegra/tegra210-soctherm.c
> +++ b/drivers/thermal/tegra/tegra210-soctherm.c

[ ... ]

> @@ -125,6 +188,12 @@ static const struct tegra_tsensor_group *tegra210_ts=
ensor_groups[] =3D {
>  	&tegra210_tsensor_group_mem,
>  };
> =20
> +static const struct tegra_tsensor_group *tegra210b01_tsensor_groups[] =
=3D {
> +	&tegra210b01_tsensor_group_cpu,
> +	&tegra210b01_tsensor_group_gpu,
> +	&tegra210b01_tsensor_group_pll,
> +};

[Severity: Medium]
Can omitting the MEM sensor group here cause a NULL pointer dereference in
soctherm_thermal_isr_thread()?

Because TEGRA124_SOCTHERM_SENSOR_MEM is absent from
tegra210b01_tsensor_groups[], ts->thermctl_tzs[TEGRA124_SOCTHERM_SENSOR_MEM]
remains NULL after probe.  In soctherm_thermal_isr_thread(),
THERMCTL_INTR_STATUS is read raw without masking against enabled interrupts:

drivers/thermal/tegra/soctherm.c:soctherm_thermal_isr_thread() {
    ...
	if (me) {
		tz =3D ts->thermctl_tzs[TEGRA124_SOCTHERM_SENSOR_MEM];
		thermal_zone_device_update(tz,
					   THERMAL_EVENT_UNSPECIFIED);
	}
    ...
}

If TH_INTR_MD0_MASK or TH_INTR_MU0_MASK is set alongside another thermal
interrupt, thermal_zone_device_update() will dereference the NULL tz via
guard(thermal_zone)(tz).  Checking that tz is non-NULL before calling
thermal_zone_device_update() would prevent the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-t210b01-th=
ermal-v2-0-83203ec6dd89@gmail.com?part=3D2
