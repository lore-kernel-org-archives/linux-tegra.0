Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819538;
	b=JfaVjcigUvBZmNd2f2VsaxpgGe9SSld1aU+FCPMPAdOCnW3VPceVdJa18MeMK3HTfpHT
	 PdopWz79S9a6XvWhpFJ6/rvDd8r5fTXnCr92nPsVnUi4n6yjpnjKqxGdMVlkhU3eN0Sae
	 jDXO+0WjvP7axqUM+iKlc8pPD5AePwlyaLBukyawLrrl4gBnst7+OB4+ag8fNZLQtf3Z9
	 ctOVr13d3XoO76VTNsWPExHBygm+E6mc4Xauk0KRgCf65fRcTe+UzeOxBmX/P29egJ2Ui
	 BSZLqu72USjOdoTWvFyzMmchkGQ8JTDYeyQLcJCRvlCwa/OiU+v/3EPBcDaJZhIAXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DDL7u0yLyrBzFwI7DkVdp4m+7Y26ceobtih9khMuQqE=;
	b=gupg7+QXg8K2uSffD2HjPUXFKJrWs/opZqXAirZsBuOLpxlmxEtEXdSWgXYzp5w960pG
	 c+yrHeV85RpCo/PDzxmZXsMzcaFB1ai4rTVu7p29x8/Xg504OrT/swrNAmH1dlbslGmXx
	 FFiTzB3HnXnXnGRos+M/lCO8peV/NnbHvK9/c9ozggI/TVJLD2CA+njSFCdhWCc716y36
	 Y9sP4e72DUq1PqHQqXdpqN4ND2RR14gyHlqi0IEemZmC315mFzO7ZHZCN4yRs4/wQlRL6
	 XzwpebiytEZtFJn8A0CjwswwxDKCARxSQbbhuUcyB8muhPXEJaPWe+sPmFCbyOKO02w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdzCV4y9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267B5606A31F
	for <linux-tegra@vger.kernel.org>; Fri,  1 Jan 2027 16:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdzCV4y9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01B71F000C4;
	Fri,  1 Jan 2027 16:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819537;
	bh=DDL7u0yLyrBzFwI7DkVdp4m+7Y26ceobtih9khMuQqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VdzCV4y9zyHxkm4v3VgBhtqZcIMNkfKvSvvX38R4fitaG2Y9w/LVn2aznDu8cywax
	 PydUJMD9/+lxFbMOluDmPwzG2opQqMQTr9P9vqZDA/Dq9xRf3NK+kEVhCybvGv36hE
	 SThHz5a/V4Zln9llYCnzApPlLXKK4kZ+SROz8jC95rFOWvSA03HTeL80q7laWEQQ3k
	 am+EySGJ7kt3lZF9J/sCwocbx21HDHWSe8vXClbclWoQrKZxrMnoUN2ui708ToufEk
	 G4oanqRD7pPJ7jYF+R5RdJWe3HOmCBZdYKhxcQazTK9kMgvPsJF5M2yJLhkaj0CvKr
	 KDRMPygmet74A==
Message-ID: <sashiko-outbox-294841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] thermal: tegra: soctherm: fix tz->lock self-deadlock on
 HOT trip update
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: linux-tegra@vger.kernel.org
In-Reply-To: <20270101154813.6013-1-wang-p23@mails.tsinghua.edu.cn>
References: <20270101154813.6013-1-wang-p23@mails.tsinghua.edu.cn>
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
Date: Fri, 01 Jan 2027 16:05:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] thermal: missing locking kernel-doc on
  thermal_trip_is_bound_to_cdev_locked()
--

commit f114a163a727e5283c6ec021033a89950796402b
Author: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

thermal: tegra: soctherm: fix tz->lock self-deadlock on HOT trip update

This commit adds thermal_trip_is_bound_to_cdev_locked() to the thermal
core helpers and uses it in tegra_thermctl_set_trip_temp() to avoid
re-acquiring tz->lock while trip_point_temp_store() already holds it.

> diff --git a/drivers/thermal/thermal_helpers.c b/drivers/thermal/thermal_=
helpers.c
> index b1152ad7acc90..2bf8fb8d92ffb 100644
> --- a/drivers/thermal/thermal_helpers.c
> +++ b/drivers/thermal/thermal_helpers.c
> @@ -54,14 +54,28 @@ static bool thermal_instance_present(struct thermal_z=
one_device *tz,
>  	return false;
>  }
> =20
> +bool thermal_trip_is_bound_to_cdev_locked(struct thermal_zone_device *tz,
> +					  const struct thermal_trip *trip,
> +					  struct thermal_cooling_device *cdev)
> +{
> +	lockdep_assert_held(&tz->lock);
> +
> +	if (!cdev)
> +		return false;
> +
> +	guard(cooling_dev)(cdev);
> +
> +	return thermal_instance_present(tz, cdev, trip);
> +}
> +EXPORT_SYMBOL_GPL(thermal_trip_is_bound_to_cdev_locked);

[Severity: Low]
Should thermal_trip_is_bound_to_cdev_locked() have a kernel-doc comment
documenting its locking requirements and NULL cdev handling?

This exported helper takes both tz and cdev, where tz->lock is private to
thermal_core.h while cdev->lock is exposed in include/linux/thermal.h.  The
unqualified _locked suffix could mislead callers into holding cdev->lock
(self-deadlocking) or omitting tz->lock (hitting the lockdep assertion).

A kernel-doc comment like the one on __thermal_zone_get_temp() noting that
tz->lock must be held, cdev->lock is acquired internally, and NULL cdev
returns false would make the contract clear.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101154813.6013=
-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
