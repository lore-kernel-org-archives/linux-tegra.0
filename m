Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797318911;
	b=I/EIvpfFeCZHHEI0sVQOs6/SlXyyQyDIU5bXtxs8RuqepbpeClOa1g1Fug4PPK9CKWly
	 5A4lJMTjvqKeNjmiNkT2cdvHriLnvFP3H9wj0qmgf8UUy79RMm6atCCcUGEj38hVFu/WR
	 PD8FRpBIvy7Vin9njzwujfoW3YQd+fq8B2qfRkQlDvtIIoUtKoCYJN0ANFmj/X2N0wU1e
	 cLMytKZbru8SJCeiJrBB0WICDcxUBa2LT/3CHgXVRsAu77OCyhUUHgWnW45Od4dv6G24m
	 Zf5jPHMUYtMlTvEn30JOTx7hZSAAge5yOGCyvO7mVO88CohFqftOj8Jg3Atap6Lb9gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2kjLFD/Wv0PcDkMqvMRLzk0vydbnzYgVFwG+jJRRAq0=;
	b=dYqhbML3tFLptk1X7fbhwi8JJ+rqnNhRqaf2wykmEuH76GMqgehKY3yEHWOcD3ZGjKZE
	 NHu+zVSVj3RX+8vZ+jOhfgANEXC0k6H6RiaxQeyi3jw/IyY6G1zZN97rHakfBXTb9sfii
	 skS45uMbW+sNc1ite0/ye6C7BKrvq99Id2+S4MXUsMrKMkeXSVcTCw5PtZtghezax8ad0
	 K7D28k6Y/NqWu8Nl5a1HPocb32cbmjh6uFsFGTbQJEnbAc/Ats2LlQooEhWOSFBEtIpPN
	 hZ2puyJA6fN+7dLyErRJnPpzbmRikP0pKWgo2/daijWz9DrmC0M5S8BlfMTaOSf4XZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lvg5Ww51;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96457606A32F
	for <linux-tegra@vger.kernel.org>; Tue, 15 Dec 2026 07:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96457606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lvg5Ww51
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso586142eec.1
        for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 23:15:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797318910; cv=none;
        d=google.com; s=arc-20260327;
        b=YFZC0SKenewVhy1FeVXXqLM/9jVianYsHZF6CZSGN8Vb+Hu+aDbtKan+OQrnehsA5P
         T1VJ/+W2dcsxE3AJbv75/hZw9qNUDrntSmZ2ZSzCQJoUox/8gCoL6KQ+6TWS/qnkwsXD
         dMzR8DQaKlMKQzj3mymrv17s3cGtWAaX6r/g89TcJLU8sxH4W3lfMhRrb/S+dwGyURuQ
         hDE9PefBWyDBHDEsGgbs4C0AZwXlf9ecO4pJfllJALLzYgnZAWYnQo5oRu4gf1izoL+G
         iuJ9qnH27Tk3q8/7r1V25MscgaaPkUI5hufVCAPT4NnlTdLdBzk0t2viao1LiLAvIb4V
         Cp0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2kjLFD/Wv0PcDkMqvMRLzk0vydbnzYgVFwG+jJRRAq0=;
        fh=s4IQq0avaqnq0rIqpXO7VqSMS+X+4MZ0g6EjcwidjT8=;
        b=VT/Sua1CPC4ash1tGdSu5E8LWeGaxj3Dp3kf31wOo2/3ZvkymNPnl+leDH/v3cbuX9
         Vog6dggC6l+1FOiWDpjAHYF+4XKA121yTmR7RLoIu6Qf+iJzacXNrxSGhYgBRQV4aSJY
         WtuaRqWgJghP7NNkkapb06ygvD9cpkagAyOH1HeJId/tBTzbjdgHjTLaFrvi6TA8cXfL
         2LqXflHDpx1rJw4KHW7CHxUlzzsCyjVnPzAFE09JygBH0yR9g8iDaZnxunuOrdiPHone
         Wu51Lu5p2CDpKgu9h721INezM2CwaETqxwcvh1AILBsCzY/dzjOtkH/UczWapp09sB/Y
         t+Ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797318910; x=1797923710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2kjLFD/Wv0PcDkMqvMRLzk0vydbnzYgVFwG+jJRRAq0=;
        b=Lvg5Ww51wILcXCiVJVuN+k2mpKq128aK/cg0P+6eqpXm3bdcIwJ9b0Lcw5/C0yudcf
         s1MIiXodDx0nymN3ciBj/ujUDoSzLVKqRCr8aGzTayWkWx3zGpF4vcB/T7Fnsk+XYoaG
         KvNplMzRLRekeQWk2HTQFHNKSJG2U/btyPiLBn6YktD+TiC5/b/HxOgxhVPA/fNA+v6J
         nHYOYeTIJel265kARKtnGnzvVpFRaJqqY8B+csTRLueosgExS9DjdR0ILJ1ahnGrQyuk
         MDqLnjmRbhbIwPwbhaYMCqAcj3bjdq5uRZFZxkRUb+lHQn15Z4l253zcNhXX9cF5ZxAS
         iYKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318910; x=1797923710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2kjLFD/Wv0PcDkMqvMRLzk0vydbnzYgVFwG+jJRRAq0=;
        b=eceJMz1eKlF5KXZZW5bSSkuR3lyKXkpiK8WI/EfnVrqzEPj435Csi1EPk9OFbtiB77
         3BySnrMAPPa1kNV1Vs3X7uLn82/Sc1glVNl18xbc05hsw+9gnTQK+V9p+u5wICfzuKlZ
         13C5X4HNScblUsubIMcsHzm7rOsXOfaTClRuqxT/NFsoRbhTpu8EmU4KzIBGiOxv5Ll9
         Kal+8w0SHYS3WjFbnOs8F1QttN3Xlp9Usr/r+HtqVj3fNh0ChcMgr73zZWuxp1wbh2l5
         lp4Zd8vMtjL3E+oVSx1Qxa/HNEnxATahGz2DzT6UkZIQvb5whzeAnm6JZ58GWosv2Jq3
         Jh3g==
X-Forwarded-Encrypted: i=1; AL+hErGse5IpIM2dZsf6JnYz+i/3lZc9CVUH+JHR7bKZvE7Yi3P0CoAndDBmoypcxvgW8oVrC9aY2e8pehPhBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKrTnVYY8QpgnqJUM/0RTqyc4UomqjlOxRjj+Mys2cnqMr2Q9s
	tx1v/R05nhbaKE0A5i7YPVF60+dJcW18sV0TQ1XXRh8vMcSD5XO26BHecemTrPOMQ8g6eEDUjCT
	nZw68/IwFnEGWs7bL7Ui04ou8VAlpZAU=
X-Gm-Gg: AZFdTZc6NBVqg2+SYrPbLV29GQAXFlxx4NY3QTSs/3I9dY7E0cHTOT+i18Ur6nZjNvl
	qRqTM0pFKcbGbf5oSbPq1jH47DMDlvH0ipOVq4sxr9sNzHOvocnXrqX4RhmH67ix2Q4u9VqCd+0
	iV3Kt9O7LbzVMa56lDubR7gHJFKKADUuPhkuqwbuM3YIAUHQkTtbvfaE1qhw9WDAxkX/nQI99Fq
	kYgitlziYOjVfcO2S36NVSrd2vmhR7BebjEfQ8lVMRUIXXB3+QwBKXRqqg1C/DE+Np81reiDd4a
	hSidv+4qjjqj58EzHvLbireG3NhYTpPVB8zRo/mFDWCT/5nJvBgq+uEH9yhAciMcFeBPpKagyXw
	HdRDD4yDDkBCmzsYAFAx42C1wD2miWN/yLpmQiduKavQ5aVUj2sxjMmpBz6CXZwO8nuE5QEWFJB
	tS8pa1R1WJB+Dz6GxvcPVU9obNnDTG7w==
X-Received: by 2002:a05:693c:63db:10b0:38a:45de:f6d5 with SMTP id
 5a478bee46e88-38a45df008fmr462465eec.7.1797318909381; Mon, 14 Dec 2026
 23:15:09 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208124141.181932-1-clamor95@gmail.com> <JNEgvVSgTkqca7_ZOv4RrQ@nvidia.com>
 <C2A82BB0-B25A-4F81-B195-F981582C53DF@gmail.com> <ldapbrUUSQ2k7FLAg9SjaQ@nvidia.com>
In-Reply-To: <ldapbrUUSQ2k7FLAg9SjaQ@nvidia.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 15 Dec 2026 09:14:57 +0200
X-Gm-Features: Aa3M54oSkFSjNMEdGsa8RM2z96n1PREGgPJMw6WrjDjReJsX-ASZDfFo3Ba7JnU
Message-ID: <CAPVz0n2684PjMum3osNfA5wGeCs8_BiN2SAkCs5j5zZj5c2NGQ@mail.gmail.com>
Subject: Re: [PATCH v10 09/12] drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=B2=D1=82, 15 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09:1=
1 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Friday, December 11, 2026 4:06=E2=80=AFPM Svyatoslav Ryhel wrote:
> > 11 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80. 08:27:03 G=
MT+02:00, Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > >On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> > >> Switch to using the atomic versions of the enable() and disable()
> > >> operations.
> > >>
> > >> This is required for RGB to acquire the next bridge state via atomic=
 state
> > >> access, which is not possible with the non-atomic functions. DSI, HD=
MI,
> > >> and SOR are also converted for consistency.
> > >>
> > >> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > >> ---
> > >>  drivers/gpu/drm/tegra/dsi.c  | 55 +++++++++++++++++++++++---------
> > >>  drivers/gpu/drm/tegra/hdmi.c | 31 ++++++++++++++----
> > >>  drivers/gpu/drm/tegra/rgb.c  | 23 +++++++++----
> > >>  drivers/gpu/drm/tegra/sor.c  | 62 ++++++++++++++++++++++++++-------=
---
> > >>  4 files changed, 127 insertions(+), 44 deletions(-)
> > >>
> > >> diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi=
.c
> > >> index 6d6adc485e51e..7189180307014 100644
> > >> --- a/drivers/gpu/drm/tegra/dsi.c
> > >> +++ b/drivers/gpu/drm/tegra/dsi.c
> > >> @@ -108,9 +108,16 @@ static inline struct tegra_dsi *to_dsi(struct t=
egra_output *output)
> > >>    return container_of(output, struct tegra_dsi, output);
> > >>  }
> > >>
> > >> -static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi=
 *dsi)
> > >> +static struct tegra_dsi_state *
> > >> +tegra_dsi_get_state(struct tegra_dsi *dsi, struct drm_atomic_commit=
 *state)
> > >>  {
> > >> -  return to_dsi_state(dsi->output.connector.state);
> > >> +  struct drm_connector_state *conn_state;
> > >> +
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(state, &dsi->ou=
tput.connector);
> > >> +  if (!conn_state)
> > >> +          return NULL;
> > >> +
> > >> +  return to_dsi_state(conn_state);
> > >>  }
> > >
> > >tegra_dsi_get_state can be removed, tegra_dsi_encoder_enable already h=
as
> > >conn_state so it can just call to_dsi_state(conn_state) to get the
> > >struct tegra_dsi_state *.
> > >
> > >>
> > >>  static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned i=
nt offset)
> > >> @@ -486,7 +493,8 @@ static unsigned int tegra_dsi_get_lanes(struct t=
egra_dsi *dsi)
> > >>  }
> > >>
> > >>  static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int=
 pipe,
> > >> -                          const struct drm_display_mode *mode)
> > >> +                          const struct drm_display_mode *mode,
> > >> +                          struct drm_atomic_commit *comm_state)
> > >
> > >This can just take a struct tegra_dsi_state * instead of comm_state an=
d
> > >then converting it.
> > >
> > >>  {
> > >>    unsigned int hact, hsw, hbp, hfp, i, mul, div;
> > >>    struct tegra_dsi_state *state;
> > >> @@ -495,9 +503,9 @@ static void tegra_dsi_configure(struct tegra_dsi=
 *dsi, unsigned int pipe,
> > >>
> > >>    /* XXX: pass in state into this function? */
> > >
> > >This comment can then be removed
> > >
> > >>    if (dsi->master)
> > >> -          state =3D tegra_dsi_get_state(dsi->master);
> > >> +          state =3D tegra_dsi_get_state(dsi->master, comm_state);
> > >>    else
> > >> -          state =3D tegra_dsi_get_state(dsi);
> > >> +          state =3D tegra_dsi_get_state(dsi, comm_state);
> > >
> > >This code is currently explicitly fetching the master's DSI state if
> > >we're configuring the slave (which happens recursively by this functio=
n
> > >calling itself below). Therefore if we pass in the struct
> > >tegra_dsi_state * directly to this function, we can just get rid of th=
is
> > >if-else and use the passed-in state.
> > >
> >
> > Oh, you are right. Tbh this place was a bit obscure to me, thank you
> > for clarification. However, if case this is the only place which
> > should be adjusted and it does not cause functional regresions, may I
> > submit it as a followup?
>
> We missed the merge window (but I've had some discussion about merging
> TegraDRM patches mid-cycle, hopefully we can do that), so I think
> submitting a v11 won't slow anything down in this case.
>

I don't mind next since I have to use it for all my patches regardless.

> >
> > >>
> > >>    mul =3D state->mul;
> > >>    div =3D state->div;
> > >> @@ -620,7 +628,7 @@ static void tegra_dsi_configure(struct tegra_dsi=
 *dsi, unsigned int pipe,
> > >>    tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
> > >>
> > >>    if (dsi->slave) {
> > >> -          tegra_dsi_configure(dsi->slave, pipe, mode);
> > >> +          tegra_dsi_configure(dsi->slave, pipe, mode, comm_state);
> > >>
> > >>            /*
> > >>             * TODO: Support modes other than symmetrical left-right
> > >> @@ -855,14 +863,21 @@ static void tegra_dsi_unprepare(struct tegra_d=
si *dsi)
> > >>            dev_err(dsi->dev, "failed to suspend: %d\n", err);
> > >>  }
> > >>
> > >> -static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
> > >> +static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
> > >> +                                struct drm_atomic_commit *comm_stat=
e)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_dsi *dsi =3D to_dsi(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_old_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_old_connector_state(comm_state, con=
nector);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +
> > >>    if (output->panel)
> > >>            drm_panel_disable(output->panel);
> > >>
> > >> @@ -919,16 +934,26 @@ static int tegra_dsi_prepare(struct tegra_dsi =
*dsi)
> > >>    return 0;
> > >>  }
> > >>
> > >> -static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
> > >> +static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
> > >> +                               struct drm_atomic_commit *comm_state=
)
> > >>  {
> > >> -  struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted=
_mode;
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_dsi *dsi =3D to_dsi(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_crtc_state *crtc_state;
> > >> +  struct drm_connector *connector;
> > >>    struct tegra_dsi_state *state;
> > >> +  struct drm_display_mode *mode;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(comm_state, con=
nector);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_sta=
te->crtc);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >> +
> > >>    err =3D tegra_dsi_prepare(dsi);
> > >>    if (err < 0) {
> > >>            dev_err(dsi->dev, "failed to prepare: %d\n", err);
> > >> @@ -944,7 +969,7 @@ static void tegra_dsi_encoder_enable(struct drm_=
encoder *encoder)
> > >>    if (value & DSI_POWER_CONTROL_ENABLE)
> > >>            tegra_dsi_disable(dsi);
> > >>
> > >> -  state =3D tegra_dsi_get_state(dsi);
> > >> +  state =3D tegra_dsi_get_state(dsi, comm_state);
> > >>
> > >>    tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
> > >>
> > >> @@ -957,7 +982,7 @@ static void tegra_dsi_encoder_enable(struct drm_=
encoder *encoder)
> > >>    if (output->panel)
> > >>            drm_panel_prepare(output->panel);
> > >>
> > >> -  tegra_dsi_configure(dsi, dc->pipe, mode);
> > >> +  tegra_dsi_configure(dsi, dc->pipe, mode, comm_state);
> > >>
> > >>    /* enable display controller */
> > >>    value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
> > >> @@ -1059,8 +1084,8 @@ static const struct drm_encoder_funcs tegra_ds=
i_encoder_funcs =3D {
> > >>  };
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_dsi_encoder_help=
er_funcs =3D {
> > >> -  .disable =3D tegra_dsi_encoder_disable,
> > >> -  .enable =3D tegra_dsi_encoder_enable,
> > >> +  .atomic_disable =3D tegra_dsi_encoder_disable,
> > >> +  .atomic_enable =3D tegra_dsi_encoder_enable,
> > >>    .atomic_check =3D tegra_dsi_encoder_atomic_check,
> > >>  };
> > >>
> > >> diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hd=
mi.c
> > >> index e8c4347f09e69..51f387c7efabd 100644
> > >> --- a/drivers/gpu/drm/tegra/hdmi.c
> > >> +++ b/drivers/gpu/drm/tegra/hdmi.c
> > >> @@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs =3D {
> > >>    .mode_valid =3D tegra_hdmi_connector_mode_valid,
> > >>  };
> > >>
> > >> -static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
> > >> +static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
> > >> +                                 struct drm_atomic_commit *comm_sta=
te)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_hdmi *hdmi =3D to_hdmi(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_old_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_old_connector_state(comm_state, con=
nector);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +
> > >>    tegra_hdmi_audio_lock(hdmi);
> > >>
> > >>    /*
> > >> @@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struc=
t drm_encoder *encoder)
> > >>            dev_err(hdmi->dev, "failed to suspend: %d\n", err);
> > >>  }
> > >>
> > >> -static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
> > >> +static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
> > >> +                                struct drm_atomic_commit *comm_stat=
e)
> > >>  {
> > >> -  struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted=
_mode;
> > >>    unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_hdmi *hdmi =3D to_hdmi(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_crtc_state *crtc_state;
> > >>    unsigned int pulse_start, div82;
> > >> +  struct drm_connector *connector;
> > >> +  struct drm_display_mode *mode;
> > >> +  struct tegra_dc *dc;
> > >>    int retries =3D 1000;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(comm_state, con=
nector);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_sta=
te->crtc);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >> +
> > >>    err =3D host1x_client_resume(&hdmi->client);
> > >>    if (err < 0) {
> > >>            dev_err(hdmi->dev, "failed to resume: %d\n", err);
> > >> @@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_enc=
oder *encoder,
> > >>  }
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_hel=
per_funcs =3D {
> > >> -  .disable =3D tegra_hdmi_encoder_disable,
> > >> -  .enable =3D tegra_hdmi_encoder_enable,
> > >> +  .atomic_disable =3D tegra_hdmi_encoder_disable,
> > >> +  .atomic_enable =3D tegra_hdmi_encoder_enable,
> > >>    .atomic_check =3D tegra_hdmi_encoder_atomic_check,
> > >>  };
> > >>
> > >> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb=
.c
> > >> index 227a178f761bd..d48d498068ac8 100644
> > >> --- a/drivers/gpu/drm/tegra/rgb.c
> > >> +++ b/drivers/gpu/drm/tegra/rgb.c
> > >> @@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *d=
c,
> > >>            tegra_dc_writel(dc, table[i].value, table[i].offset);
> > >>  }
> > >>
> > >> -static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
> > >> +static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
> > >> +                                struct drm_atomic_commit *state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >>    struct tegra_rgb *rgb =3D to_rgb(output);
> > >> @@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct dr=
m_encoder *encoder)
> > >>    tegra_dc_commit(rgb->dc);
> > >>  }
> > >>
> > >> -static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
> > >> +static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
> > >> +                               struct drm_atomic_commit *state)
> > >>  {
> > >> -  struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted=
_mode;
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >>    struct tegra_rgb *rgb =3D to_rgb(output);
> > >> -  u32 value;
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_crtc_state *crtc_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct drm_display_mode *mode;
> > >> +  u32 bus_flags, value;
> > >> +
> > >> +  /* Get mode flags */
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(state, enc=
oder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(state, connecto=
r);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->c=
rtc);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >>
> > >>    tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
> > >>
> > >> @@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_=
encoder_funcs =3D {
> > >>  };
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_rgb_encoder_help=
er_funcs =3D {
> > >> -  .disable =3D tegra_rgb_encoder_disable,
> > >> -  .enable =3D tegra_rgb_encoder_enable,
> > >> +  .atomic_disable =3D tegra_rgb_encoder_disable,
> > >> +  .atomic_enable =3D tegra_rgb_encoder_enable,
> > >>    .atomic_check =3D tegra_rgb_encoder_atomic_check,
> > >>  };
> > >>
> > >> diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor=
.c
> > >> index ebac9068b670f..8a4d5e30ea286 100644
> > >> --- a/drivers/gpu/drm/tegra/sor.c
> > >> +++ b/drivers/gpu/drm/tegra/sor.c
> > >> @@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct=
 tegra_sor *sor)
> > >>    }
> > >>  }
> > >>
> > >> -static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
> > >> +static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
> > >> +                             struct drm_atomic_commit *comm_state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_sor *sor =3D to_sor(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_old_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_old_connector_state(comm_state, con=
nector);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +
> > >>    tegra_sor_audio_unprepare(sor);
> > >>    tegra_sor_hdmi_scdc_stop(sor);
> > >>
> > >> @@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct dr=
m_encoder *encoder)
> > >>    host1x_client_suspend(&sor->client);
> > >>  }
> > >>
> > >> -static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
> > >> +static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
> > >> +                            struct drm_atomic_commit *comm_state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >>    unsigned int h_ref_to_sync =3D 1, pulse_start, max_ac;
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_sor_hdmi_settings *settings;
> > >> +  struct drm_connector_state *conn_state;
> > >>    struct tegra_sor *sor =3D to_sor(output);
> > >> +  struct drm_crtc_state *crtc_state;
> > >> +  struct drm_connector *connector;
> > >>    struct tegra_sor_state *state;
> > >>    struct drm_display_mode *mode;
> > >> +  struct tegra_dc *dc;
> > >>    unsigned long rate, pclk;
> > >>    unsigned int div, i;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> -  state =3D to_sor_state(output->connector.state);
> > >> -  mode =3D &encoder->crtc->state->adjusted_mode;
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(comm_state, con=
nector);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_sta=
te->crtc);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +  state =3D to_sor_state(conn_state);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >>    pclk =3D mode->clock * 1000;
> > >>
> > >>    err =3D host1x_client_resume(&sor->client);
> > >> @@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm=
_encoder *encoder)
> > >>  }
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers=
 =3D {
> > >> -  .disable =3D tegra_sor_hdmi_disable,
> > >> -  .enable =3D tegra_sor_hdmi_enable,
> > >> +  .atomic_disable =3D tegra_sor_hdmi_disable,
> > >> +  .atomic_enable =3D tegra_sor_hdmi_enable,
> > >>    .atomic_check =3D tegra_sor_encoder_atomic_check,
> > >>  };
> > >>
> > >> -static void tegra_sor_dp_disable(struct drm_encoder *encoder)
> > >> +static void tegra_sor_dp_disable(struct drm_encoder *encoder,
> > >> +                           struct drm_atomic_commit *comm_state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_sor *sor =3D to_sor(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_old_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_old_connector_state(comm_state, con=
nector);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +
> > >>    if (output->panel)
> > >>            drm_panel_disable(output->panel);
> > >>
> > >> @@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_=
encoder *encoder)
> > >>    host1x_client_suspend(&sor->client);
> > >>  }
> > >>
> > >> -static void tegra_sor_dp_enable(struct drm_encoder *encoder)
> > >> +static void tegra_sor_dp_enable(struct drm_encoder *encoder,
> > >> +                          struct drm_atomic_commit *comm_state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_sor *sor =3D to_sor(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_crtc_state *crtc_state;
> > >> +  struct drm_connector *connector;
> > >>    struct tegra_sor_config config;
> > >>    struct tegra_sor_state *state;
> > >>    struct drm_display_mode *mode;
> > >>    struct drm_display_info *info;
> > >> +  struct tegra_dc *dc;
> > >>    unsigned int i;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> -  state =3D to_sor_state(output->connector.state);
> > >> -  mode =3D &encoder->crtc->state->adjusted_mode;
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(comm_state, con=
nector);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_sta=
te->crtc);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +  state =3D to_sor_state(conn_state);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >>    info =3D &output->connector.display_info;
> > >>
> > >>    err =3D host1x_client_resume(&sor->client);
> > >> @@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_enc=
oder *encoder)
> > >>  }
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers =
=3D {
> > >> -  .disable =3D tegra_sor_dp_disable,
> > >> -  .enable =3D tegra_sor_dp_enable,
> > >> +  .atomic_disable =3D tegra_sor_dp_disable,
> > >> +  .atomic_enable =3D tegra_sor_dp_enable,
> > >>    .atomic_check =3D tegra_sor_encoder_atomic_check,
> > >>  };
> > >>
> > >> --
> > >> 2.53.0
> > >>
> > >>
> > >
> > >
> > >
> > >
> >
>
>
>
>
