Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972801;
	b=yX1LDDhZmh3PPi7C1KXf9+PO2DODsefYHW7vidIJs7tG2KHHTM/97QBpDcKE8xSIxtjd
	 GvT071cg2Hw+5Pk/EPtT7wWGqnC42/CsVdDhFojIICbWES21bE1t6AcwdQjVAoRF+vHMm
	 6zby9lhuXOV3LHZWrlNAsdzBE1XdlQxz0Zm2TG+IgU38Zdez30QedN+TPpH0Z1Z7LPj1g
	 hQFgFfF0OduNVk191h53N7/mg7wl3KvZspTR1D1e1PfjSiqxidHVq6D8b0u8iDtgYHpdQ
	 SgoxHnMj+Ig0JJF/wwQavfSX1An02I+nworpTKmdlAhrj++w0GlojrCRugpFPz6mjYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nripF9Tb0+pypnyqNcaw6xuG28eYVBkuLsbOp0WIJVw=;
	b=nNpjZwjV2WlHtZTVGekHkDcRPW6JJQ2y3WYL0SnqAeV2jNh93d5AQtj3gUU47ovAxP8z
	 ncLHdes2zCJEoiKID7ky3oWffkLmHQPWwLV42o/ZioKX1ZFPSzNbdDaHr6cT/N2++iXan
	 Gb1cfXTsj5NdeeZqmg5/rXvORtOmUu1ge4z6BW8HbXWQ3dgbB69QH2RnQ+iHVl/QMoHlc
	 FkroOvp0cdvLcwWMiajutfdmK7Vk8FDjp3gLCze0XqLn/oM9jQVZZg4lVD3Ua/zHcgHx3
	 XsqbN6NPS+A5eXOgywESjmfxQBCM6I7Y9u9FzF162pGcP+s9MFkSc9PW7D+JrqT/w/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkkZNJ+h;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BAE607D56B
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 07:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79BAE607D56B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkkZNJ+h
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c526cd606f0so91707366b.3
        for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 23:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796972799; x=1797577599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nripF9Tb0+pypnyqNcaw6xuG28eYVBkuLsbOp0WIJVw=;
        b=SkkZNJ+hadWXiorSzNSDbtbXDEiqEwsjYPJcgMOXPpyPSYyNeovkv5qddQi5F4TOGN
         Xt65WYUktC5k1vrnR+2XCS2JVtHJNgPQpL5KP1fEcg+aBjG8u9KKewnLWMSY5QghDARx
         cY/rjxmwD1PPxDnbf1NYH61MgJkqJz18G+mSXv8pmLyA1g03A1PnGD0y9Vl19ReSD6xt
         EQ24iUi59aKP+zZsdVFTi4InaEzFtLjmdLgoRWu84R0IDCceeZRJM4OMXEyJBS0ZzFm+
         76g9hpfiJVtbB5I4qVfUdTfOU7gR0nnsS1rIAETZh2ZpU2ehpOVpSeu/c5pOjPfOe2fu
         8Fiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972799; x=1797577599;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nripF9Tb0+pypnyqNcaw6xuG28eYVBkuLsbOp0WIJVw=;
        b=wEeSBvmU4gh41OhiQJ/BPlQ1rVX77KYyrXnDbuBVC8Fbgf/ICNcfK+vPrl0gPGDbQi
         2kcagneL2dFgNgrn0WJvNS6tMylRvx8cAQ3YL7WYVRxhmU/HLbEzMu5IJTjlasRm1QGM
         QtxxOR1VTS8vsti6xXhp2Rceb0nMLuDuVNJ+yEx3iaIpdXCR18+rJmyDyrAtohNV2bbS
         zdmJEN9YmtZhg/p1NN7e2WtCA2Rh2oNDZCLM5m87BWlbORLlfjIPHJlD1AXR+lV+M1nq
         wDIKPUNZuxOPfq41ihi98svJmo0VPC8kP1NAlHS0X+4PR01scKm9jB7dEQg6Iiy0MjGq
         FM0Q==
X-Forwarded-Encrypted: i=1; AL+hErE08jbLiosUAgT07mY+qbNJj84pdZzszsLFXeXLe0znyUWMCIDjeIFNKXuvuJ96fOlofiLb7AJtPlNTSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiIX65ewVkNcjMZgIMx+VOcGZPhwPi1gVwhmbAwMC3qJzIVf5p
	WzPe6dq0pEIQDSPSnJQkCO/KxuCE/xwRENx5EGfFKJW1Na0bDd6DemSw
X-Gm-Gg: AZFdTZfjxaT0U9H/blzKGuigXJ1S0DXcPsiOZ0y80THsbpC/mOkxj551/Hj2i1g4yTO
	TXbnQLsBMjm7A2whGNuuHuC9Rqx32lM7O4a/RJXVQn2PEQe5j7VITLC+SkhTwH3BTHZlOvcnk8Z
	zISOq8yytPMAkc0rfVGmDAgCiNLo++oIabxBzQCraKxQug0XnwMauMOJP9txj50gnfR+n+DevYw
	pH9JvzwZ4apARLsnwZdJyP4ZMVUW/jNFUDAOUSKYWu1jtxeW8XK3gKKk9XmxyJ2Nv8y0vUrvpIe
	dI0Dmg0Tphpogbg/+FBbdI8WFnexYQVBpGsiEANNtIHc6SvxBBmfnBGQCxo2R962WMY55wpTO8D
	FXGaQ++JBapsU+ZCTg1wT/+ElEo/0oLLEPSUEuj7CLysSRE/TC28EHMf66Bgce7aNRbfrAyQdeA
	i5jDmx0t/xGpryEocLQP2PPavCV2TND4wW4zRzegwR+UetejuF5vfvWW5Tx3aGgQBxWHQ3zG3/w
	4RB0g9aW24faNN5VAGgK4bBalB5ha8P6zT5qc/xiWJYcPGPJ7O7nCDmVC49fhP90gsaveW7lZdr
	g829aaL+WkKmdo3SGEQF4+jIxSIfR3kKqCBoHhhH+DKHMAd//2yjM8yAfDI+WWYScURhaH3uJTm
	Rjv6WypCByYUx8XXt7FaB/ekEcn2eRYECOa7cZRc3lc3ejdqFNtg=
X-Received: by 2002:a17:907:3d51:b0:c55:a853:5d98 with SMTP id a640c23a62f3a-c55d10ad382mr96901166b.10.1796972798081;
        Thu, 10 Dec 2026 23:06:38 -0800 (PST)
Received: from ehlo.thunderbird.net ([178.137.180.187])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985390sm49591266b.42.2026.12.10.23.06.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:06:37 -0800 (PST)
Date: Fri, 11 Dec 2026 09:06:34 +0200
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mikko Perttunen <mperttunen@nvidia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, devicetree@vger.kernel.org
CC: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v10_09/12=5D_drm/tegra=3A_Convert_to_u?=
 =?US-ASCII?Q?se_atomic_versions_of_drm=5Fencoder=5Fhelper=5Ffuncs?=
User-Agent: K-9 Mail for Android
In-Reply-To: <JNEgvVSgTkqca7_ZOv4RrQ@nvidia.com>
References: <20261208124141.181932-1-clamor95@gmail.com> <20261208124141.181932-10-clamor95@gmail.com> <JNEgvVSgTkqca7_ZOv4RrQ@nvidia.com>
Message-ID: <C2A82BB0-B25A-4F81-B195-F981582C53DF@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

11 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80=2E 08:27:03 GMT=
+02:00, Mikko Perttunen <mperttunen@nvidia=2Ecom> =D0=BF=D0=B8=D1=88=D0=B5:
>On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
>> Switch to using the atomic versions of the enable() and disable()
>> operations=2E
>>=20
>> This is required for RGB to acquire the next bridge state via atomic st=
ate
>> access, which is not possible with the non-atomic functions=2E DSI, HDM=
I,
>> and SOR are also converted for consistency=2E
>>=20
>> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail=2Ecom>
>> ---
>>  drivers/gpu/drm/tegra/dsi=2Ec  | 55 +++++++++++++++++++++++---------
>>  drivers/gpu/drm/tegra/hdmi=2Ec | 31 ++++++++++++++----
>>  drivers/gpu/drm/tegra/rgb=2Ec  | 23 +++++++++----
>>  drivers/gpu/drm/tegra/sor=2Ec  | 62 ++++++++++++++++++++++++++--------=
--
>>  4 files changed, 127 insertions(+), 44 deletions(-)
>>=20
>> diff --git a/drivers/gpu/drm/tegra/dsi=2Ec b/drivers/gpu/drm/tegra/dsi=
=2Ec
>> index 6d6adc485e51e=2E=2E7189180307014 100644
>> --- a/drivers/gpu/drm/tegra/dsi=2Ec
>> +++ b/drivers/gpu/drm/tegra/dsi=2Ec
>> @@ -108,9 +108,16 @@ static inline struct tegra_dsi *to_dsi(struct tegr=
a_output *output)
>>  	return container_of(output, struct tegra_dsi, output);
>>  }
>> =20
>> -static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi *d=
si)
>> +static struct tegra_dsi_state *
>> +tegra_dsi_get_state(struct tegra_dsi *dsi, struct drm_atomic_commit *s=
tate)
>>  {
>> -	return to_dsi_state(dsi->output=2Econnector=2Estate);
>> +	struct drm_connector_state *conn_state;
>> +
>> +	conn_state =3D drm_atomic_get_new_connector_state(state, &dsi->output=
=2Econnector);
>> +	if (!conn_state)
>> +		return NULL;
>> +
>> +	return to_dsi_state(conn_state);
>>  }
>
>tegra_dsi_get_state can be removed, tegra_dsi_encoder_enable already has=
=20
>conn_state so it can just call to_dsi_state(conn_state) to get the=20
>struct tegra_dsi_state *=2E
>
>> =20
>>  static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned int =
offset)
>> @@ -486,7 +493,8 @@ static unsigned int tegra_dsi_get_lanes(struct tegr=
a_dsi *dsi)
>>  }
>> =20
>>  static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pi=
pe,
>> -				const struct drm_display_mode *mode)
>> +				const struct drm_display_mode *mode,
>> +				struct drm_atomic_commit *comm_state)
>
>This can just take a struct tegra_dsi_state * instead of comm_state and=
=20
>then converting it=2E
>
>>  {
>>  	unsigned int hact, hsw, hbp, hfp, i, mul, div;
>>  	struct tegra_dsi_state *state;
>> @@ -495,9 +503,9 @@ static void tegra_dsi_configure(struct tegra_dsi *d=
si, unsigned int pipe,
>> =20
>>  	/* XXX: pass in state into this function? */
>
>This comment can then be removed
>
>>  	if (dsi->master)
>> -		state =3D tegra_dsi_get_state(dsi->master);
>> +		state =3D tegra_dsi_get_state(dsi->master, comm_state);
>>  	else
>> -		state =3D tegra_dsi_get_state(dsi);
>> +		state =3D tegra_dsi_get_state(dsi, comm_state);
>
>This code is currently explicitly fetching the master's DSI state if=20
>we're configuring the slave (which happens recursively by this function=
=20
>calling itself below)=2E Therefore if we pass in the struct=20
>tegra_dsi_state * directly to this function, we can just get rid of this=
=20
>if-else and use the passed-in state=2E
>

Oh, you are right=2E Tbh this place was a bit obscure to me, thank you for=
 clarification=2E However, if case this is the only place which should be a=
djusted and it does not cause functional regresions, may I submit it as a f=
ollowup?=20

>> =20
>>  	mul =3D state->mul;
>>  	div =3D state->div;
>> @@ -620,7 +628,7 @@ static void tegra_dsi_configure(struct tegra_dsi *d=
si, unsigned int pipe,
>>  	tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
>> =20
>>  	if (dsi->slave) {
>> -		tegra_dsi_configure(dsi->slave, pipe, mode);
>> +		tegra_dsi_configure(dsi->slave, pipe, mode, comm_state);
>> =20
>>  		/*
>>  		 * TODO: Support modes other than symmetrical left-right
>> @@ -855,14 +863,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi =
*dsi)
>>  		dev_err(dsi->dev, "failed to suspend: %d\n", err);
>>  }
>> =20
>> -static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
>> +static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
>> +				      struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_dsi *dsi =3D to_dsi(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *connector;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connect=
or);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +
>>  	if (output->panel)
>>  		drm_panel_disable(output->panel);
>> =20
>> @@ -919,16 +934,26 @@ static int tegra_dsi_prepare(struct tegra_dsi *ds=
i)
>>  	return 0;
>>  }
>> =20
>> -static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
>> +static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
>> +				     struct drm_atomic_commit *comm_state)
>>  {
>> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mod=
e;
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_dsi *dsi =3D to_dsi(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_crtc_state *crtc_state;
>> +	struct drm_connector *connector;
>>  	struct tegra_dsi_state *state;
>> +	struct drm_display_mode *mode;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connect=
or);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->=
crtc);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +	mode =3D &crtc_state->adjusted_mode;
>> +
>>  	err =3D tegra_dsi_prepare(dsi);
>>  	if (err < 0) {
>>  		dev_err(dsi->dev, "failed to prepare: %d\n", err);
>> @@ -944,7 +969,7 @@ static void tegra_dsi_encoder_enable(struct drm_enc=
oder *encoder)
>>  	if (value & DSI_POWER_CONTROL_ENABLE)
>>  		tegra_dsi_disable(dsi);
>> =20
>> -	state =3D tegra_dsi_get_state(dsi);
>> +	state =3D tegra_dsi_get_state(dsi, comm_state);
>> =20
>>  	tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
>> =20
>> @@ -957,7 +982,7 @@ static void tegra_dsi_encoder_enable(struct drm_enc=
oder *encoder)
>>  	if (output->panel)
>>  		drm_panel_prepare(output->panel);
>> =20
>> -	tegra_dsi_configure(dsi, dc->pipe, mode);
>> +	tegra_dsi_configure(dsi, dc->pipe, mode, comm_state);
>> =20
>>  	/* enable display controller */
>>  	value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
>> @@ -1059,8 +1084,8 @@ static const struct drm_encoder_funcs tegra_dsi_e=
ncoder_funcs =3D {
>>  };
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_dsi_encoder_helper_=
funcs =3D {
>> -	=2Edisable =3D tegra_dsi_encoder_disable,
>> -	=2Eenable =3D tegra_dsi_encoder_enable,
>> +	=2Eatomic_disable =3D tegra_dsi_encoder_disable,
>> +	=2Eatomic_enable =3D tegra_dsi_encoder_enable,
>>  	=2Eatomic_check =3D tegra_dsi_encoder_atomic_check,
>>  };
>> =20
>> diff --git a/drivers/gpu/drm/tegra/hdmi=2Ec b/drivers/gpu/drm/tegra/hdm=
i=2Ec
>> index e8c4347f09e69=2E=2E51f387c7efabd 100644
>> --- a/drivers/gpu/drm/tegra/hdmi=2Ec
>> +++ b/drivers/gpu/drm/tegra/hdmi=2Ec
>> @@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs =3D {
>>  	=2Emode_valid =3D tegra_hdmi_connector_mode_valid,
>>  };
>> =20
>> -static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
>> +static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
>> +				       struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_hdmi *hdmi =3D to_hdmi(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *connector;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connect=
or);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +
>>  	tegra_hdmi_audio_lock(hdmi);
>> =20
>>  	/*
>> @@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struct d=
rm_encoder *encoder)
>>  		dev_err(hdmi->dev, "failed to suspend: %d\n", err);
>>  }
>> =20
>> -static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
>> +static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
>> +				      struct drm_atomic_commit *comm_state)
>>  {
>> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mod=
e;
>>  	unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_hdmi *hdmi =3D to_hdmi(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_crtc_state *crtc_state;
>>  	unsigned int pulse_start, div82;
>> +	struct drm_connector *connector;
>> +	struct drm_display_mode *mode;
>> +	struct tegra_dc *dc;
>>  	int retries =3D 1000;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connect=
or);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->=
crtc);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +	mode =3D &crtc_state->adjusted_mode;
>> +
>>  	err =3D host1x_client_resume(&hdmi->client);
>>  	if (err < 0) {
>>  		dev_err(hdmi->dev, "failed to resume: %d\n", err);
>> @@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_encode=
r *encoder,
>>  }
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_helper=
_funcs =3D {
>> -	=2Edisable =3D tegra_hdmi_encoder_disable,
>> -	=2Eenable =3D tegra_hdmi_encoder_enable,
>> +	=2Eatomic_disable =3D tegra_hdmi_encoder_disable,
>> +	=2Eatomic_enable =3D tegra_hdmi_encoder_enable,
>>  	=2Eatomic_check =3D tegra_hdmi_encoder_atomic_check,
>>  };
>> =20
>> diff --git a/drivers/gpu/drm/tegra/rgb=2Ec b/drivers/gpu/drm/tegra/rgb=
=2Ec
>> index 227a178f761bd=2E=2Ed48d498068ac8 100644
>> --- a/drivers/gpu/drm/tegra/rgb=2Ec
>> +++ b/drivers/gpu/drm/tegra/rgb=2Ec
>> @@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *dc,
>>  		tegra_dc_writel(dc, table[i]=2Evalue, table[i]=2Eoffset);
>>  }
>> =20
>> -static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
>> +static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
>> +				      struct drm_atomic_commit *state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>>  	struct tegra_rgb *rgb =3D to_rgb(output);
>> @@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct drm_e=
ncoder *encoder)
>>  	tegra_dc_commit(rgb->dc);
>>  }
>> =20
>> -static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
>> +static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
>> +				     struct drm_atomic_commit *state)
>>  {
>> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mod=
e;
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>>  	struct tegra_rgb *rgb =3D to_rgb(output);
>> -	u32 value;
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_crtc_state *crtc_state;
>> +	struct drm_connector *connector;
>> +	struct drm_display_mode *mode;
>> +	u32 bus_flags, value;
>> +
>> +	/* Get mode flags */
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(state, encoder=
);
>> +	conn_state =3D drm_atomic_get_new_connector_state(state, connector);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc)=
;
>> +	mode =3D &crtc_state->adjusted_mode;
>> =20
>>  	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
>> =20
>> @@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_enc=
oder_funcs =3D {
>>  };
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_rgb_encoder_helper_=
funcs =3D {
>> -	=2Edisable =3D tegra_rgb_encoder_disable,
>> -	=2Eenable =3D tegra_rgb_encoder_enable,
>> +	=2Eatomic_disable =3D tegra_rgb_encoder_disable,
>> +	=2Eatomic_enable =3D tegra_rgb_encoder_enable,
>>  	=2Eatomic_check =3D tegra_rgb_encoder_atomic_check,
>>  };
>> =20
>> diff --git a/drivers/gpu/drm/tegra/sor=2Ec b/drivers/gpu/drm/tegra/sor=
=2Ec
>> index ebac9068b670f=2E=2E8a4d5e30ea286 100644
>> --- a/drivers/gpu/drm/tegra/sor=2Ec
>> +++ b/drivers/gpu/drm/tegra/sor=2Ec
>> @@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct te=
gra_sor *sor)
>>  	}
>>  }
>> =20
>> -static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
>> +static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
>> +				   struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_sor *sor =3D to_sor(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *connector;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connect=
or);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +
>>  	tegra_sor_audio_unprepare(sor);
>>  	tegra_sor_hdmi_scdc_stop(sor);
>> =20
>> @@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct drm_e=
ncoder *encoder)
>>  	host1x_client_suspend(&sor->client);
>>  }
>> =20
>> -static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
>> +static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
>> +				  struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>>  	unsigned int h_ref_to_sync =3D 1, pulse_start, max_ac;
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_sor_hdmi_settings *settings;
>> +	struct drm_connector_state *conn_state;
>>  	struct tegra_sor *sor =3D to_sor(output);
>> +	struct drm_crtc_state *crtc_state;
>> +	struct drm_connector *connector;
>>  	struct tegra_sor_state *state;
>>  	struct drm_display_mode *mode;
>> +	struct tegra_dc *dc;
>>  	unsigned long rate, pclk;
>>  	unsigned int div, i;
>>  	u32 value;
>>  	int err;
>> =20
>> -	state =3D to_sor_state(output->connector=2Estate);
>> -	mode =3D &encoder->crtc->state->adjusted_mode;
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connect=
or);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->=
crtc);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +	state =3D to_sor_state(conn_state);
>> +	mode =3D &crtc_state->adjusted_mode;
>>  	pclk =3D mode->clock * 1000;
>> =20
>>  	err =3D host1x_client_resume(&sor->client);
>> @@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm_en=
coder *encoder)
>>  }
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers =
=3D {
>> -	=2Edisable =3D tegra_sor_hdmi_disable,
>> -	=2Eenable =3D tegra_sor_hdmi_enable,
>> +	=2Eatomic_disable =3D tegra_sor_hdmi_disable,
>> +	=2Eatomic_enable =3D tegra_sor_hdmi_enable,
>>  	=2Eatomic_check =3D tegra_sor_encoder_atomic_check,
>>  };
>> =20
>> -static void tegra_sor_dp_disable(struct drm_encoder *encoder)
>> +static void tegra_sor_dp_disable(struct drm_encoder *encoder,
>> +				 struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_sor *sor =3D to_sor(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *connector;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connect=
or);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +
>>  	if (output->panel)
>>  		drm_panel_disable(output->panel);
>> =20
>> @@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_enc=
oder *encoder)
>>  	host1x_client_suspend(&sor->client);
>>  }
>> =20
>> -static void tegra_sor_dp_enable(struct drm_encoder *encoder)
>> +static void tegra_sor_dp_enable(struct drm_encoder *encoder,
>> +				struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_sor *sor =3D to_sor(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_crtc_state *crtc_state;
>> +	struct drm_connector *connector;
>>  	struct tegra_sor_config config;
>>  	struct tegra_sor_state *state;
>>  	struct drm_display_mode *mode;
>>  	struct drm_display_info *info;
>> +	struct tegra_dc *dc;
>>  	unsigned int i;
>>  	u32 value;
>>  	int err;
>> =20
>> -	state =3D to_sor_state(output->connector=2Estate);
>> -	mode =3D &encoder->crtc->state->adjusted_mode;
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connect=
or);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->=
crtc);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +	state =3D to_sor_state(conn_state);
>> +	mode =3D &crtc_state->adjusted_mode;
>>  	info =3D &output->connector=2Edisplay_info;
>> =20
>>  	err =3D host1x_client_resume(&sor->client);
>> @@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_encode=
r *encoder)
>>  }
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers =3D =
{
>> -	=2Edisable =3D tegra_sor_dp_disable,
>> -	=2Eenable =3D tegra_sor_dp_enable,
>> +	=2Eatomic_disable =3D tegra_sor_dp_disable,
>> +	=2Eatomic_enable =3D tegra_sor_dp_enable,
>>  	=2Eatomic_check =3D tegra_sor_encoder_atomic_check,
>>  };
>> =20
>> --=20
>> 2=2E53=2E0
>>=20
>>=20
>
>
>
>

