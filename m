Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791970;
	b=yzRk3Akll1C2eDKA3QNq9iVliNgur0e7GxoYt7d4oVc0pyP2s9JvwbPIE5ohH26jxsC7
	 /M3i6aw+HteJUjJjo3gCLNAEnHu3x9AjU8qzuwkBUkhveYOZKBPWigAL27GOiquLNbTfK
	 Zl9vJWT0hO4oZ9NHFYbS+J3emgExRLfrq9wlwM4ERUabQpXIDxirN6hT+HJsf9pWULGAU
	 4dN+SJnQ7GdY2LUAPWJtxQaStaEPeFPVZsYhKDZe2VzrHM8/miyATWH7eX/9YKcQfdLSy
	 ddvdgmaweF3swqUnCrHJQBuxkCkLXu/seFFQL5nd0dh1kdwre4gWXFhG+7LcHaPk/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CmnTuc8/+woP2Y4KNhaceg5pPeuiGduvpdiBj8EgENc=;
	b=Il/rKaebPEUDHTHIHUq8G843XOpX5hqxykcBmfqY4CiyOcnKn5zNgMszLZNdW84xYZuA
	 CB0CVHcIse2Hai5FQA/CaGOXNMZGdFEHI5QGRzznvK92V74qhm+0JWWZEh5OeSgzeidrM
	 dU8hMMRLKlA2x5O0zk4DfH3gswXF6zLmpotrMMf58vpVa1TiHkPXxkDWfvcG18XID3pD/
	 835G+cRt2KVpGsCeyMejmtA+l+I7unM8RFc/+IOvA2UbbjYOpnm5nFCgRwQE39SWFdC0T
	 T8s3vYhqJLInIHPiXjngHYv7bRCl5qHDia1tp3QGWGWYyVq4dBtPgmVeb5yqciBuOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZFSTwfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134D4606A31F
	for <linux-tegra@vger.kernel.org>; Fri,  1 Jan 2027 08:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZFSTwfZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F81C1F000CA;
	Fri,  1 Jan 2027 08:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791969;
	bh=CmnTuc8/+woP2Y4KNhaceg5pPeuiGduvpdiBj8EgENc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZFSTwfZLGyVzg+V3eyXJd+FADx4uoe8KsZ+ay83shi1eIcZ19JCR+qCQboDUjPzU
	 OQp6HK/vSatWJSEXZfXNgjiXOL0Zg6FloOh8gH7FzaTaNtuMeL7Ff/oYMrMaWdDZL3
	 gD3OeOjD5oFNrWG6XqGc/t0ju8lA8VfQjF4JgfX2mpNHkOupTEHxBq6FxqVk4xT+gW
	 tFZ4oGXM0q/Awc5BZOBJRffU1ocZnpzl9XIH4UKTa4FjFDaxNddJo6Ww3kyHrxIeQU
	 QBaFrV0t8h66Su+duSzmCZbRk0eU/wVce6Ec9KCksEh9ZlkrXO7HXfaz9ylTL6cYb5
	 XLofyz4wOTaHA==
Message-ID: <sashiko-outbox-294576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/tegra: dpaux: stop probe on runtime resume
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
In-Reply-To: <20270101074555.132-3-liu1298662399@gmail.com>
References: <20270101074555.132-1-liu1298662399@gmail.com>
 <20270101074555.132-3-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:26:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/tegra: dpaux: missed err_pm_put conversion leaks PM ref
  on probe failure
--

commit e053a7077dcaa93593866701dc7a432f35ae81ee
Author: Jiawen Liu <liu1298662399@gmail.com>

drm/tegra: dpaux: stop probe on runtime resume failure

This commit checks the return value of pm_runtime_resume_and_get() in
tegra_dpaux_probe() and splits the error teardown into err_pm_put and
err_pm_disable so a failed resume skips pm_runtime_put_sync().

> diff --git a/drivers/gpu/drm/tegra/dpaux.c b/drivers/gpu/drm/tegra/dpaux.c
> index 6050850ca9f20..ab6dd510bc356 100644
> --- a/drivers/gpu/drm/tegra/dpaux.c
> +++ b/drivers/gpu/drm/tegra/dpaux.c

[ ... ]

> @@ -572,8 +574,9 @@ static int tegra_dpaux_probe(struct platform_device *=
pdev)
> =20
>  	return 0;
> =20
> -err_pm_disable:
> +err_pm_put:
>  	pm_runtime_put_sync(&pdev->dev);
> +err_pm_disable:
>  	pm_runtime_disable(&pdev->dev);
>  	return err;
>  }

[Severity: Medium]
Does splitting err_pm_disable here leave the
devm_of_dp_aux_populate_ep_devices() error path leaking the runtime PM
reference?

drivers/gpu/drm/tegra/dpaux.c:tegra_dpaux_probe() {
    ...
	err =3D devm_of_dp_aux_populate_ep_devices(&dpaux->aux);
	if (err < 0) {
		dev_err(dpaux->dev, "failed to populate AUX bus: %d\n", err);
		goto err_pm_disable;
	}
    ...
}

When devm_of_dp_aux_populate_ep_devices() fails, jumping to err_pm_disable
skips pm_runtime_put_sync(), so tegra_dpaux_suspend() never runs and the
clocks stay enabled.  device_unbind_cleanup() -> pm_runtime_reinit() then
forces RPM_SUSPENDED without resetting usage_count, leaking the PM ref.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.132-=
1-liu1298662399@gmail.com?part=3D2
