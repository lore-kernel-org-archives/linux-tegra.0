Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839565;
	b=ZNdDT92yUCKtfDY8vKmvSujo/1ZJ09EwKkzpl2mseEiIslYHydnbuVFzww7twVrjdsvx
	 ULN4Vb/3Bj2NZgpD0jLXWaJDsf1UfRp+EDoQR3k+AugHOq8mzxov+MkpMjPsmVgPyFg9j
	 NttzWoU2yra12YQ/hzsyY3JwHdxjJ4rSQXrdwC2ahN6BORxjdCmkVe8JIaqh1zhHyUV3v
	 7qjfPNXw0Ns6HNOoVJaKPIf5DIIMOObdvaydNEIocW0ifrKJZCwOmrnhHFZ/1XO0H64Uw
	 lGwltDV9fxOohqK0ehKd4Xeo0yw2l5AcD7QVmfLlA35525S6URnVnjZ/hCfqTlJoQvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
	b=K4f2Ggbbtr+jbGn8/kstGgRkJph0mkCsMpX2iyfbKzND+fdSiwwxYOnVjn+oEz3ZYZWo
	 SWL7kz3VIQAyWc7vfax6JuzuSbouQHSID8yHhtmljSLbKzVhcAhp1aOaGnpgBRiFKsf4v
	 JOVTdoBY7vrwsynXDFtyFpV4wXzIDOFR7jfiESuG6hO+XpuFWch8UpEljNljlx+GFh8hu
	 FPNh+26czpBm+qiakNW2rqQ0mTUJA4y1YmQh7qT5UC1IuPgio5sR0enn1uztD1Uzpzger
	 Z+/pTZsUwGisTO+u1nPkf9qicwzs0ifzTgGz10WI5tlPkO2jI1QvSqB/jVdTMT55Vqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQKkBarf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E18606A681
	for <linux-tegra@vger.kernel.org>; Mon, 21 Dec 2026 07:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E18606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQKkBarf
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso7064267eec.0
        for <linux-tegra@vger.kernel.org>; Sun, 20 Dec 2026 23:52:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839564; cv=none;
        d=google.com; s=arc-20260327;
        b=EL/0sit/IYZA76lLyoc4XXMsjQMPS0lbsMKSZZDKv2qnYXfH/eGYhCEx4aDMXPDc04
         OCWixlkN7w5wpkV/EF5Zo3tXeU8Ojh+4CItHV+X9isfs2fuRNFOmAMBetkZMlhG6lEyi
         HapThhvcQhs25hSILmtLr6omW7Ck0xLFKLtovS7qxNR/2iCj8WCjumRZ9w0w7h0g87z0
         zJmih4pMp/1RFl+vIscst6cMCcTXzOBGbnxHBpYMh22z7MYZgjI75WJYIGk3xIiBVBff
         as82e+ufW5hMsSqS+VYENc5GDkiA0qzlhOrMd4zdR43VAwfKiMMaGM64ZzlguLiNSM0X
         xB3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        fh=nova7JGdA0cfIbWKYHw5C8ojKgGNtV8lVSCsFGRoM84=;
        b=A/g/eudiYeWq8hyeqNWSwIOCq2ofxuN7ahgMRXtHeMlSU2TanMWNLo38PVc7Syl9su
         NV+8TXzl6R8ET1vOYE0ZXO3paSWadzIGlNBL6ZnQPqWKqRTKdnHi3DlPfE9S5aAXoACo
         YDDlA7L7ec4wGK+vh+ds7suFTIBsbNHOcss6+JgCw2Md0glzBNpsYjutmSa4O6+T6eyw
         7ztIf+HXqk8lpHgFWm75fXOVO4UVd45Kth4JqFqFy02pzt7iva4M9mK/LrWSGTo/ZK+d
         jzRTCpMJDK8Tc6WpRiAsWn4lNMTnhnUdpBERve/FAcUhzcbA29KztizwcXnTc6fzkmGQ
         OWew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        b=UQKkBarfgGapwWXO+m+mZIRTh83S+nCcl9S5tyA3RUY+WdrsPdZtNcfYENFrHRA5UV
         wKb3P81c4c4DUcL48NRMTZ2ATy+dv3kJanMUKwDyMT0zwYJnwapABdxC0yfQKfuwRZpv
         hL2IJyFdEHD5OEc/LVPAh5gX8eHXylXaN8xQo2aj0CBk0xDT2ceHCj2jM/6DYtIfpg+j
         RKTVXOthNk9nHX3MNUSefDjisTy9qQ6wDIZBfWcllbKJTKabwbq5YGzVigRhCcpnsttC
         AcjVIwzsfjalCBvfz5Y5UP3b0qDO4hxK4grynnlhDGPJvzmBFvPFPmonkqbqO2i73bsO
         Neiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        b=17RyJJvHP797rzAIuF3sW18g3jMx2dSOcRVASWvdfa3wuNe85ElAy9KjwI1o41JmZ+
         6JdhOXYJgV1stiMOFqC/XPB+oT3tCo6cj6EJCY6Ahx0k+1znV+aXRKbxgXP4K4f6llnt
         BPdqjRyDKeEsKwFWXlJC5hmlh5il17V66xQKgqREJTxfXCtGoxjnUwYvCpf7GkX/AmLD
         5b/z+IY1patYhTpGR7kCeKNdCvdSBk15263S+Wnul6tkS7H2khCQ3rJBVidyNP7R69/c
         7YCwd2cp4FBpsy9V4xFUGFCj7fZq3RC3gsaElTyty2ij+LQk04DaIfgRYC0AtVec6PL+
         m3Kg==
X-Forwarded-Encrypted: i=1; AL+hErFyX4QC83vhHaFxReO+C488uhZjlXf1UxZ2gOHhN5ZENkNtOMoGvDXG054x/pX/BH+RA0gmv9f8hVREiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+DJ8mKmc+SV+CVn+mjjAfN+PKo7rVzYOjFE5sPudIlB3AEk3o
	amvRAp0L5dTlmSDwJO7UciXPzxYejkmhXEd82HBb8efE8y5jGdxhhG8AXnZpbB2PvatdQG43lFD
	UprCpFYAK8DSI9t6Q73fVwGa4zfmpLFc=
X-Gm-Gg: AZFdTZeUC/fOdoqgYJetNX6IdW8PkTXgFuGXSxFybVun2m/NYsLuxWISYe/n7qWK4Jb
	1KlYqva5fF6mMgYR75MkmJqUjOiUoRpeU7q/0KX/ROtw7z4kgnWlctN289ObSLx3ZgxFkLDx6dU
	Q7n/Vcn6eGSZbTKZnk5rAyF2iHy0ec72IOAO2u871hV/17K+wAdq48iW1PQWYC6PNRXit/LILem
	z6ngAizSDRnljtNBdElNedkWxjEBidTEA5O5T8Oe11mfMPRsGOAs4nA4QwEvDHOAnLxuo0asEkx
	/IIT+Aolsf9QtYAvRXu59MCOtBJqXmjMxVuuFMaciSc3r93NbLFeOreuTBvb8MElMAOf+dyFZeB
	CVdr9Zft2SwlKVzKV4o0ds22NnYtvcnPqdX2TXOVCWmd2WclrQJ3mKTaw65WsyCJRQouUldhdok
	6GwTkTC88tp80l0LGLyh7JswgnLAiqtLh0bIpZU2Tqke6FmVIWLspx
X-Received: by 2002:a05:693c:41d4:10b0:38a:ac63:84a with SMTP id
 5a478bee46e88-38aac630ac2mr3835630eec.30.1797839563805; Sun, 20 Dec 2026
 23:52:43 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com> <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 21 Dec 2026 09:52:32 +0200
X-Gm-Features: Aa3M54o7MPD_ZdNTbEH5Ab_ObrDcj175WzEIPplYvCwlH-G2nNpGJoxzuMJDUW0
Message-ID: <CAPVz0n2_mRLg5b_kTLm+o5+2z_vbF+YLXHqq4REcqn7X=_WDOw@mail.gmail.com>
Subject: Re: [PATCH 3/4] ARM: tegra: roth: Add the panel reset GPIO
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 20 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 06:5=
5 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LH500WX1-SD03 reset line is wired to PH3, as in the NVIDIA
> downstream board file. Describe it so the panel driver can reset the
> panel before running its init sequence.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index f48d5c37e848..c73894b3e830 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -45,6 +45,7 @@ panel@0 {
>
>                                 power-supply =3D <&vdd_lcd>;
>                                 backlight =3D <&backlight>;
> +                               reset-gpios =3D <&gpio TEGRA_GPIO(H, 3) G=
PIO_ACTIVE_LOW>;
>                         };
>                 };
>         };
>
> --
> 2.56.1
>

You should squash this patch with patch 4 since you are making
adjustments to the new layout in the same node, changing it gradually
will cause problems with application and bisectability.
