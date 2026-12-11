Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796966209;
	b=fSVd39y3uXcCOLYvFyQDSUTu4bTV3uAE73ceQfkWLcahT445G3/RJfg/zWAbmks2ysxT
	 CaS8be6hDzxwVf380AoVT4JWJGMwuyOh11neiwYFt7su4F8Hz6nhBd/yM4zelnn0S8OAy
	 VmOqnBqE0Bw84UvoL8VGjHUjO8uSNgM9cFykAY7mRhkDstBSqg2BAUubzPbB0ZVgSDjZ1
	 QSD4zqtVoFr8mqEWfwUnEATX6ISsLvlcsFBgZVPwNQYrW6mdQ2p4gpy3AOaxVufM/fzmx
	 jaoDMgQfehLngN3Qnpn5tnGLQupCuLJuwBG5kIZJMDZH/EJAXEo0iKZqLAsZZbwvlMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
	b=ykcHFlrIquflDI+QtYMNMrYXjPfPWtDCQKuM7x9ITT4tVK/vV3CBIMkW4BZXtTIZqHCI
	 JzZMGVoqmlvbFJgutrA1vShB3Fk5Pnp3HbbTZq84bNF4Pp8UgSJGJnuceXBMEw5kWTUB7
	 QXqymAf4am8zvbI4Zf2pOAMZDcu+VXedWY0UPdy5Wln2FEHwkyvmEhnPxaDFg8dtnXY8A
	 3ae4l6jJn6d1YMbx+5TsKj6Au4i4O9a30pTVVpMwTgpQS/ojqkInWPSAklGShGQ5GHwwe
	 gC2KO2egZRDFMpi0n2YxaIsyuTErswz7f5bNaozTMYoGcHgZjUqtVYSbo0tjx9jxwoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJtvNZYg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC65606A31D
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 05:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJtvNZYg
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961ed97bcso58657985a.1
        for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 21:16:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796966208; cv=none;
        d=google.com; s=arc-20260327;
        b=NoNkrE8OQ7y10UY4VKmBwFY98HgBhFgBLxczgQFq7j+Q+LE7+wPl6iZiiao4p+gydD
         NixiYm4guHZ7VbjKCFsH0fCrgjVmxH7eKTaAn934GVf8AO1cPZOepg10D4PbEmxX2QrY
         /ZsrLBl7p5f4r2VklPXGUUE/Ww0sc+otugtbiyH2l3HwcBmNiOOzRkc3mRRYOE2q8T/d
         rAaApdY3QqUEtSpHrinrdjHmCHD/xSgfLPqQCwrlNluVsfL6CnrPK3Gpo+czuXOhmwdP
         1bwFx7rxezEDMAzp47SuCeq+MipPaUvCXHiEpBs+fuQ4ne3MYNqhFujPFMzy6sTGRLXL
         DJDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
        fh=VGXeOo0p0AN3eZemngYrH3V6YKPrjmjRFYx7sp3Uzd0=;
        b=JyHGuzeC0sPA8HT7Yg/KP7hbAPa6/tRmYw40H5jyTsKQIx6cvKXiGxuQO5fYZTBKX1
         7O1Q3DaVCdqxEwyRU2QUoUPeP80wcm2x4xLyoPicHcUAe1EKb/xQVdNRZvjnbfgY+4qB
         zfwYxNWB/oZYVSTjZrwE07xh8Q9ZryPW4cyZTz6FQ1VIkH+XzptXxlAjqxcEebeN2RQI
         +y2vymsFEb38YllnfaJGgsXLF3RmS/wqFmn1m928NViziKTeuO/lhFXcIqQ+OaZvp4VP
         2dKiXe/PZAWAMPERtJXDOZq+uZI/5KX9Z9dRZgk1a7ccVA9gh0mQ+kBajt+OXwHeW7wm
         v32g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966208; x=1797571008; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
        b=sJtvNZYgLPln5uM+rP61QvMcdcbN2jh8isvD0nf9w8+uuhVS4LCYVxUeEJwwLg2kh5
         FUNXi6UTLA7HGWeJW9Y/ip7udQ+ouZ5Fg3315gjJnps+e6SAlW53cUrZU8iNulTguMi7
         G28SwDx9YLYBjW06x7AodfPcoZHnVlJxn9w25ntkPoOtWDcm76grgytjouBWSSiOLMm8
         lqQGLBaDyIwkSR57pFYk4In8P2KQQoSlpggkIjC6eckElGSNtnNp58SHYMpVDVN394yi
         nfscBeULwhLnqe2rTDdOiNKHBjaM0ESznuoV37RXdNNUJQ9mJrwMwYP9stdZcuCkvoSR
         73Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966208; x=1797571008;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
        b=PEr502jtod+ZidFuNzKHqV1k4/R2/HdtlIh4ZIuRFdzuXNiNakcYtsDaCTmI4XsSZh
         xoB9bngkPF5fLDEgC0A8sr+iFGE2Qk0QW3gDmQ3JOMlfZdn2EMLgRCqehfjx9x+FFeAl
         4Pa0t99mTQM74+zv82/j/Tv73gDLgRItOZNWIi4MvIzH/5wQeFAUO01jLJ1Em0zwjP4R
         WHNx7Z6oTA/44exWJiape7GP6JrLYXnyXIehLuvvICKyMAcSSWa6AWA85w4A8XpPO5P9
         sohbKO2/4G6jvBW5wj2Sua7WEt10ENLgxXmX+iC+Evehw6eZq0qr+YxcVJGzFvCvijKk
         ABOg==
X-Gm-Message-State: APuU4Z/ldseZoo4Py3JRdybUqgt/8X1oyYgBJTZdB+wtjnNJp7NQznqk
	HBmwpkpaP7ISa9TMOYaL2ZXp1kdMhPJiIT01bL/FAPg/oLU+hK8k1Dv5VYyb951Qx9ns79Md+8N
	ciMeM4jsdj3pLzMf75G6XBGKIRfrmCCY=
X-Gm-Gg: AZFdTZcFBTGisHtoytpAAnGC0i1O+8FGeDvxtTHxATKrpR9l4Ah01C6LVAaPtnJXKyM
	pwVrfWtak8Ol8LQeRWhmb+qrLXiVeOBSqwgIsg7l3E0NpjJZVxM0fu+nGBOHiXAeUuPxTOIR1t1
	+UMUP1mtNK8kAR9rQGpqRNuB3dDoLQ9ysKmxXT3mdp/iA5GK2/ySRayen/LkLGnWGpVRtXBPZfq
	NX0zdAkVlqxMC55869d5KxXzRgQgopSU3fCqod+f7BghJQI6kUTHeC4BuSbuZVLLdIP1OdsavGm
	pY9cZLPfimP1xdZ1Br455N+K7byLQ8hOGTkVnDHbZ1ZN+hfn2cJs1obDgZPoPZ5wqbFpAzT3KLc
	VpUZvARuN5R3Lm8siUjZ+E7KUx4v5lCynciiDg/ddJ5cy9JRCVHG1lbdxm6xvqjoydMqIDIIKGD
	+0al+/wMjstr+R7cndP3VxZw==
X-Received: by 2002:a05:620a:6cc2:b0:93c:7040:bf7b with SMTP id
 af79cd13be357-94ae6aa8021mr205680185a.9.1796966208329; Thu, 10 Dec 2026
 21:16:48 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
 <CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com> <pId5Ep6SRVyZFHputFkh0g@nvidia.com>
In-Reply-To: <pId5Ep6SRVyZFHputFkh0g@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 15:16:35 +1000
X-Gm-Features: Aa3M54pTjYqXPLqXo-1n_84Bmh3Padf4l7iw5u6w96TRVZK-XWPhRGtU2xodZtA
Message-ID: <CAPM=9twf95G-OdLutU78nfJNd7y=z4MM1toGXHzNWaK_UEPjXA@mail.gmail.com>
Subject: Re: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-tegra@vger.kernel.org, Lyude Paul <lyude@redhat.com>, 
	Danilo Krummrich <dakr@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Simona Vetter <simona@ffwll.ch>, Thierry Reding <thierry.reding@kernel.org>, 
	Jonathan Hunter <jonathanh@nvidia.com>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, Thierry Reding <treding@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 7 Dec 2026 at 18:31, Mikko Perttunen <mperttunen@nvidia.com> wrote:
>
> On Monday, December 7, 2026 2:25=E2=80=AFPM Dave Airlie wrote:
> > On Wed, 2 Dec 2026 at 15:26, Mikko Perttunen <mperttunen@nvidia.com> wr=
ote:
> > > This series adds support for the GV11B GPU on the Tegra194 SoC.
> > >
> > > - Patches 1-2 fix GV100 fault decoding.
> > > - Patches 3-5 address programming of non-VRAM aperture IDs.
> > > - Patches 6-10 update CPU coherency setup and allow use of coherent
> > >   memory for USERD.
> > > - Patches 11-13 are related to GV11B having no CPU-visible BAR2.
> > > - Patch 14 adds the GV11B chipset and MMU configuration and lets the
> > >   Tegra suspend and resume callbacks skip devfreq on GV11B.
> > > - Patches 15-17 boot the ACR loader and PMU firmware, and have the
> > >   FECS/GPCCS/GR setup.
> > > - Patches 18-19 complete the Tegra platform configuration for GV11B.
> >
> > I started reviewing this, I've pushed 2, 3,4,5 and 9 to drm-misc-next.
> > I already had 9 in a local tree for spark,
> >
> > I think 1 just needs some fixes from Sashiko for turing if needed?
>
> I don't expect it to break anything for Turing -- looking at official
> headers the engine IDs don't have the high bit set unlike what Sashiko
> suggests.
>
> OTOH, it's also not really for this series. I'm planning to send other
> fixes later so I can add the missing Turing path changes to the patch
> and respin later.
>
> The same applies to the other Sashiko findings; they shouldn't break any
> existing platform and I think they are better addressed with separate
> fix patches rather than changing the patches in this series.

Okay I've pushed every patch in this series to the 7.6 -next queue
except the last one and the precursor from Sascha,

If we can work out the plan to land that, then we can push the enable
one, if you feel we can push the enable one with the clock fix, I'm
also okay to do it.

Dave.
