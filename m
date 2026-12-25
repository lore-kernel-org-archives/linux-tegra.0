Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174585;
	b=pH3LqDBoLFPxMzoYWv4UjVw9G1ztW8hMMGhzjr4LxjdmEmAFuyOJuqN6qa//YyoByivk
	 PBFV9oRmXsdWcIKkvBVrK5FGf0ojo6vfZ3nYD+OUQADmss3QxDXYbOy1turCud4htR9+L
	 8e2i7X47qCV3Ea5lAwB3oIxoUDT7Q5H4GDd3lqKVFwCtx1BpzVeJjI9Sq2DfxjSujNnFy
	 BXE9mkYbUixvdzTrnoE0iFmJi7lem7gVc9EfJZczOXXPE9Uez64O/u+2s9f6axPfW2A9m
	 hk9hczpQqVabu0x8WngaFXb6vB5jdvTq2CjDENkY6P8XEOckkt5rPBbxiBuk6LL3JRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TTFy8CDx/oJKOT3PCM+owKlrSR6Bi//32Mj4m0DPZos=;
	b=RCYuoa3xPUT1ov04+IABmmHI373/i22tmCb9IO9IROlvZl4vzgCMjMco2rM4hkuVW9mg
	 MWXGRmTeuZYWcOi6g24rrz+V1V3KnXQoVmsRtAp7mc1mO3UzckE4uasHTKEJerIPzHKxF
	 513P/RejXWTBfh8MhQrx8SMmAdLutnyoEQLkjuJCa5H+rjt4fwe5FleNEbR7UbsRXQXUl
	 13QTUZ64Ydx6dWH5AgKkLfN6dJ9TTUHlDL0CQfmfT1izTXP0FTeQZtTBslLaFCfTS3KCg
	 vT7JWhyBGiCTJmtayaNhOBhH1O5s7cWnpzXwY0pf9F5E3TjQAVGo4/KBW3oKOK8u58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3kE61eu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07491606A31A;
	Fri, 25 Dec 2026 04:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3kE61eu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24BE81F000D9;
	Fri, 25 Dec 2026 04:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798174584;
	bh=TTFy8CDx/oJKOT3PCM+owKlrSR6Bi//32Mj4m0DPZos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3kE61eui/mWLIKthEzDdjdyeNqS1ZqV4EbKzXEIaCyHpgjzrmkNeUuJdErt2Q207
	 6NBNIVhoB+XORx24nrlQVAcpqUbH2bS3EVvChoODhQSevR7CCk4Tp17TcajmyPzCIZ
	 OlYfd8k3RD096dkn4fn66WGX8ZBS76Be6YSvpTPUGcu39ak/0DQHQncoPcK/yduaJ5
	 +IRqfAyHyfNW6vLkgnIIgdR2WpeoqVzOTz1wLwYOCHEfJqR3tDowc+mxsrGRhQnofg
	 0e1i7/FODr9BXD8672lzvXBtpIDu1fXcIYAq3RLFspC5NT7SO0xfYfq6m6z9ywK6Sf
	 BBoDM33bCLwVA==
Message-ID: <sashiko-outbox-287904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/16] drm/bridge: add the connector_init callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
In-Reply-To: <20261225-drm-panel-orientation-v3-8-48775405e7c5@oss.qualcomm.com>
References: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
 <20261225-drm-panel-orientation-v3-8-48775405e7c5@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 04:56:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: connector_init() API lacks cleanup and lifecycle
  documentation
--

commit b82524923565f456e965f248985c102f368d1086
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/bridge: add the connector_init callback

This commit adds an optional connector_init callback to drm_bridge_funcs
and exports drm_bridge_chain_connector_init() to invoke it across all
bridges in an encoder chain when a connector is created.

> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
> index b6cdbc172f689..3d145059439f8 100644
> --- a/drivers/gpu/drm/drm_bridge.c
> +++ b/drivers/gpu/drm/drm_bridge.c
> @@ -874,6 +874,37 @@ void drm_bridge_chain_mode_set(struct drm_bridge *fi=
rst_bridge,
>  }
>  EXPORT_SYMBOL(drm_bridge_chain_mode_set);
> =20
> +/**
> + * drm_bridge_chain_connector_init - let the bridges set up a connector
> + * @encoder: encoder the connector has been created for
> + * @connector: the connector
> + *
> + * Calls &drm_bridge_funcs.connector_init for all the bridges in the enc=
oder
> + * chain, starting from the first bridge to the last. It should be calle=
d by
> + * the code creating a connector for the chain, after the connector has =
been
> + * initialized and before it is registered.
> + *
> + * RETURNS:
> + * 0 on success, a negative error code on failure
> + */
> +int drm_bridge_chain_connector_init(struct drm_encoder *encoder,
> +				    struct drm_connector *connector)
> +{
> +	drm_for_each_bridge_in_chain(encoder, bridge) {
> +		int ret;
> +
> +		if (!bridge->funcs->connector_init)
> +			continue;
> +
> +		ret =3D bridge->funcs->connector_init(bridge, connector);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL(drm_bridge_chain_connector_init);
> +
>  /**
>   * drm_atomic_bridge_chain_disable - disables all bridges in the encoder=
 chain
>   * @bridge: bridge control structure
> diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
> index a22a0bdf32515..8e29961e20ef5 100644
> --- a/include/drm/drm_bridge.h
> +++ b/include/drm/drm_bridge.h
> @@ -881,6 +881,27 @@ struct drm_bridge_funcs {
>  				    struct drm_connector *connector,
>  				    bool enable, int direction);
> =20
> +	/**
> +	 * @connector_init:
> +	 *
> +	 * Called when a connector is created for the encoder chain containing
> +	 * this bridge, before the connector is registered. This lets the bridge
> +	 * set up the parts of the connector it knows about, e.g. attach
> +	 * properties.
> +	 *
> +	 * The callback is invoked through drm_bridge_chain_connector_init(),
> +	 * it is not tied to the bridge being the last one in the chain or to
> +	 * the &drm_bridge.ops of the bridge. The bridge chain is locked while
> +	 * it runs, so it must not attach or detach bridges.
> +	 *
> +	 * This callback is optional.
> +	 *
> +	 * Returns:
> +	 * 0 on success, a negative error code otherwise
> +	 */
> +	int (*connector_init)(struct drm_bridge *bridge,
> +			      struct drm_connector *connector);

[Severity: Low]
Should the kernel-doc for connector_init and
drm_bridge_chain_connector_init() spell out the cleanup, lifetime, and
locking contract?

drm_bridge_chain_connector_init() returns on error without rolling back
earlier bridges, and there is no teardown callback in drm_connector_cleanup=
().
A bridge driver could therefore allocate unmanaged resources or keep a raw
connector pointer that leaks on failure or dangles after teardown.

Documenting that callbacks must limit themselves to connector- or
drmm-managed setup, and that drm_bridge_chain_connector_init() locks
encoder->bridge_chain_mutex, would make the contract clear to callers and
implementations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-drm-panel-=
orientation-v3-0-48775405e7c5@oss.qualcomm.com?part=3D8
