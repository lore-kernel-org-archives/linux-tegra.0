Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341231;
	b=vKpzZrX2v8+LqSpDp3Ma2YNRuETwuAMBnNj3lRAgMpgSPRcD5AsKgjJgPVBPQkAeIGwt
	 4Jg+G4OB+urpwA9xbxhDE1vxbNl7/r3uRTQigtgARkJ1QXuTqIBbQrZBtZlXIQaVLVboX
	 oGldZ4QjH9fyJjkb9+2I0Q1e5oSG1Vajp83ZYukqsQlYOjovNktUr1BUW/0LHsjd+XwNk
	 llNfpehCl6OcZ+nMwn3FLfj+u6G8+e64DhR+ukGoJrFjj5fZXaOHalicXmBCdd67vkUvh
	 XkTmwsNKPNK02Hg3HplndKpXdmOVF1wCTv0yP2u/vwU1QniIWMo2xeJrG0pFXfLgUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=du4tdUDD3UeDJHUeLcHDww4oOX34MAlRgx0kzsvjop4=;
	b=rnLmtmOcgGmau/ueBsRGcu/RkQQ8fnvl6mGuL7iFq+TOBuWZDohW9bSXBQQAH8IGjgmh
	 XMVH78ywdR7HVaX7coWE8aQeqk19n7DTPhpDFu5uTXEKJF4QYV6kFkizRx1A/hXUHmgzk
	 e8AanxEpuF9CCID2DEC5kJBViCs9fUFLqliSNChCTX/IoVGG54wha2IqK1lMPeKrq4IDg
	 T9euwtSGa8ZHrse//hdUGwE5Jd/Ogf0EZ4KLDRO43HYF8a5mnMckRt1rkfG/C46C3hSmd
	 jVPkPMOlMGudgRN5+6aXSY2Otrn09miQC4aAoPujc09j0dthNNLOoNuXfTB+eclC/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3qftOLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4178B606A31A
	for <linux-tegra@vger.kernel.org>; Sun, 27 Dec 2026 03:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3qftOLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E285C1F000D9;
	Sun, 27 Dec 2026 03:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798341231;
	bh=du4tdUDD3UeDJHUeLcHDww4oOX34MAlRgx0kzsvjop4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U3qftOLHvbfRkqOPYDaqIwpF/28/GZSFUIBccF2dl9KR7SrvTwEDRI7OJJO0rnP3o
	 4ZRGYqzhPsi5afakJrU3bQlToNttbqh1AdH65cvdKsICHExCQ1XfSJWYSW4oiT5GCf
	 31gKl6N5Tycj/hUaeX53VI8+eddMJx35MInkXk9Q4UcBR4w2z6u2+fAppG6KMEPh3d
	 aeUsYHwwLFF8sZYE4l00wkf6O33gzisohhyVEKZgpgrlSaJ4mYo5DpXfCA+o/ZQzGB
	 UwvOQOb1YLd7Jtl18DoTP9f8cAZPQ7uV+Scvjmr+FdX3xUbwfwOdl7ENQr3jkHvMHh
	 oaD4V+xarA09w==
Message-ID: <sashiko-outbox-289340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] thermal: tegra: Account for missing sensor types
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: linux-tegra@vger.kernel.org
In-Reply-To: <20261226-t210b01-thermal-v2-1-83203ec6dd89@gmail.com>
References: <20261226-t210b01-thermal-v2-0-83203ec6dd89@gmail.com>
 <20261226-t210b01-thermal-v2-1-83203ec6dd89@gmail.com>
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
Date: Sun, 27 Dec 2026 03:13:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thermal: tegra: missing NULL check in
  soctherm_thermal_isr_thread()
--

commit 66e398160cae7c20f2957b7401b9ed7b90416350
Author: Aaron Kling <webgeek1234@gmail.com>

thermal: tegra: Account for missing sensor types

This commit sizes the tegra->thermctl_tzs array to
TEGRA124_SOCTHERM_SENSOR_NUM instead of soc->num_ttgs so variants with
non-contiguous sensor IDs can index it by sensor ID.

> diff --git a/drivers/thermal/tegra/soctherm.c b/drivers/thermal/tegra/soc=
therm.c
> index 851fd287a2be3..a67312f826fac 100644
> --- a/drivers/thermal/tegra/soctherm.c
> +++ b/drivers/thermal/tegra/soctherm.c
> @@ -2171,7 +2171,7 @@ static int tegra_soctherm_probe(struct platform_dev=
ice *pdev)
>  			return err;
>  	}
> =20
> -	tegra->thermctl_tzs =3D devm_kzalloc_objs(&pdev->dev, z, soc->num_ttgs);
> +	tegra->thermctl_tzs =3D devm_kzalloc_objs(&pdev->dev, z, TEGRA124_SOCTH=
ERM_SENSOR_NUM);
>  	if (!tegra->thermctl_tzs)
>  		return -ENOMEM;

[Severity: Medium]
Does soctherm_thermal_isr_thread() need to guard against NULL entries in
thermctl_tzs[]?

Sizing thermctl_tzs[] to TEGRA124_SOCTHERM_SENSOR_NUM leaves NULL slots for
sensor types absent on a given SoC variant, such as mem on Tegra210B01.
soctherm_thermal_isr_thread() reads raw unmasked THERMCTL_INTR_STATUS and
passes the hardcoded sensor slot directly to thermal_zone_device_update():

drivers/thermal/tegra/soctherm.c:soctherm_thermal_isr_thread() {
    ...
		if (me) {
			tz =3D ts->thermctl_tzs[TEGRA124_SOCTHERM_SENSOR_MEM];
			thermal_zone_device_update(tz,
						   THERMAL_EVENT_UNSPECIFIED);
		}
    ...
}

If a status bit for an absent sensor is ever set in THERMCTL_INTR_STATUS,
thermal_zone_device_update() will hit a NULL pointer dereference on
tz->lock inside guard(thermal_zone)(tz).  Checking that tz is non-NULL
before calling thermal_zone_device_update() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-t210b01-th=
ermal-v2-0-83203ec6dd89@gmail.com?part=3D1
