Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798235700;
	b=07xiGDWP6W839uMNWHfBAoAeZk/IeRe/dmvr5ceV0cg0zaM2JQPyEEuUkB4zVkiOuz2l
	 uRR4Q9aCZHJW+xjTW2JweG06YlbwsG5F1dK+iWl4roEreurFaVHRGa2UMyFFvdDk96q5f
	 dSLR60hFvF9bl0Od9WnyeQjUrrU3EZkiybfcpT10MyNg2yBDKykITP45OgSU+ujyvmLup
	 nkystmFzN8yloRcs+hTXdDwsixpnaiSRfD3X2kmMHtZNqDU910s9NvBHjzrd6n8rPCD/l
	 T65WO/p/Dc7zyR1xfaKlKhgLaowr8umDXI/42zYc2cpX1ixhzZE/izzmboDssvyA62w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=I8WH/51d8VIHShYSm5KnA2E2OtSLQlSpK5Nv5n2nSXQ=;
	b=AonB3v/K0P2lqSFXuJxUrY0MF+qNrSasbYo+5FGe/D5qWG8P7sB3yHCSIVTIGVofJwCh
	 Qk81FklO9TTzUIrJdBXfdS61Y+1K5jr9eFdyG/q0OhcFjkwFkL/7dP9ZAz2geRzXlqwrz
	 0hCTL1eTRxApIK55YKSR33ldUEegKbtMoka2GlwwpSVxVyDpveaHfJeRgidQTSjO9TWq6
	 6ROsn3aiMS783oVikik/8wLCYbjZLuWBW/K3ELnJbVJfT/g87sq+H4Tx3upK6+wYbETs/
	 BMknQUDkFKlPgPV7IuBriZTdWE3mJOja5eoMd2JrOlpbbdCg0dkm7LzrxRCvxyfFV+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1m079lB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645D7606A320
	for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 21:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1m079lB
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5c022939aso2479207e87.3
        for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 13:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798235698; cv=none;
        d=google.com; s=arc-20260327;
        b=nGmE17WAbiNAvUNYTzHNW3RwINur8jrNsrICzq0/8FSKRo/NOxjyiixKvoQ1hsnqQ9
         8+xIIZIDaVkyQjjbRjIbGYDonDD3lCkYv/HPIZAo50ehS09qm9Wn49QLY6iQnIiyjx7L
         OyGOu28X6fPnnCtXx/M3XWc0jz9XH1HkePngaCKBSWj56VEl6BefOEaxFZhdvR5n+uYc
         YC7DT3NSGRZfCx/YRhqRKXpQP2/kUpFOoxD1Xr9c1dlTuySC4bSXRgi3n4uVDOeOGC7I
         AXp3Scd4YmleMe1CvP4Jp6fjrohasN5gg5RFrNxu28TSlIafNaoSTN0vBuqqqN+KBKPh
         V7hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I8WH/51d8VIHShYSm5KnA2E2OtSLQlSpK5Nv5n2nSXQ=;
        fh=SGw4GDWqeotQkGYSjsC6dxMMxHwaI754MU201biIkOE=;
        b=kFxXipCTGpUqqFaUlverfOd8ANg3JSO7f8oaFOpkXUBAYKOFDWQJudQm6E7x46mxP9
         ih9v+DYfnbAJPBoI7ZG2nuSM+pvS2VX16iOcumYh97bUXP/wQQWf6YxwqCufcXrgF4i4
         CxWCcMFvrwcbAnEYcCWKhCyuERzQCQtillnYZATh9IsvKWq5yqkeWCTB+TGwFefwiSuz
         65rzphtkA+w3TRXqlAsT0T9tiI0UoUfwvYhIfJ9U9gPROdsRxuneBLsCYNWK3pvoOilq
         DTQt6hgTp7aEd06I/Azi0f4cNMUVi36wimo5U1Mnn5PGGIiiZ+vb1GU1tY8YSNaFpnBE
         3dnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235698; x=1798840498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8WH/51d8VIHShYSm5KnA2E2OtSLQlSpK5Nv5n2nSXQ=;
        b=g1m079lBITfYyvkUNKld0fp+7dlEun9Aw1OtsiJ13pfjv95zrxTolUlwoybhWb46+K
         eUAXO0+QNV78ZA1zj4qeosO3WApSG50I2P/N0Fwoz5tnbW17nntb3AuNjRBkIoSIJxjV
         OM+wzKDa72UnisZXGVXZ2bu4kCv2lhsJyWSBRwZDrzpe1PQyD5MPAuEI8Y4Qwu588VHV
         I4h7HC4IJnpAXWR+Px9ttfMCuqjhfXYhFgn9XQ219IkPnvJG84JHUoeKlO7ijeMYvoEY
         URRP1QXn7hJOdA8aL1hTsyq3EIq82T18CmTXjUUGG1rqtpp8QR9jQW3LYGZ4VPgz75ze
         Mpvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235698; x=1798840498;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8WH/51d8VIHShYSm5KnA2E2OtSLQlSpK5Nv5n2nSXQ=;
        b=jU6R1FLMnWTPX9xkct3MiELomx4fnYi93kTUY0a0F2X0eYtIaRGvxrY1DaM1Zq0z5r
         c3JJjFaaqb12UWja+hK4AepvafPhqWp7b8uvjs4B2FTAVlCuOnzzJkcDrIK16EwMwb4e
         MtZEBMYHwb6qIUH8zqrzND9OcCEMZyE/oBhJaMoRlGCfjCkdzQTJCkW7jpw9fyCPRg6Z
         MNpx21Yp5+m9X3mhJO3OAAeBNK/b5MST43YYUc9JuM+9BpnL+vZtCnWj8l7RN/cLeAli
         YW4J9MrXLPdaTaHabOMbPXxKUJ+AGs/eVYDMnAyfnTpdkTMzbG3yL25yRFNzu8FUmetg
         uiYg==
X-Forwarded-Encrypted: i=1; AL+hErFOFYXbwPiO2w7QD/25rz4GVCPjyOwTLchFDEXi/VfOH9G5VE4pm05FfvQCGKvrT5Q16YfbXZh96jwikA==@vger.kernel.org
X-Gm-Message-State: AB4q+uELREC4kBfNDHnyU+jkIbifDOonSgqgJetw1xxOdPl0O2hATdTY
	dYzFsl2Gq/ZbXi9gTss+J1SYHZDSLynjGPn74h8rZrnKknnE727KANXIrLrNLrInIZ30bkhN9C+
	GLEsJNw92wWCDIz06ybTZnf+OGjBRuTWoE3sWy7Y=
X-Gm-Gg: AZFdTZc58Ac22Y6Qme2TJRTuO2PQgi1HEwEvBfwGhbozZKlZ9nf/UzH7V1ULSWAgJVb
	vcBW567RiQCryFg8XWUWrFQuSnrJ4tcY+eXV7JOK4eue3qR1QXnv3Lue2ZJPWbAe8MOlrSrDXx7
	5T6Oan4RD1s/JSylPIp55lMRHEoAoU9anH30BXJVwJwfd5JCxrVDmPH3+boT7uvDbG7WStDLn5w
	C4c7ftXrsFyx4OLQrIzniNIQcwt0SuXDBoMZwH/5CkNhEsh9uyiBDpSdcw7UOvhxeVR2pYlZoNI
	ApZsEMqckXcvx5VC7U/waKPGZPDjjKWAWoLvywtGFFwx7ssUD2q+UMC1G2W7yihtwMC/GT32XK9
	deHK9NRYU6HM8n66MxXjphLi5TwfPNMIdInPv8CbX/279nL8j3vXZbWAJuSAGkO8DGXw112Q8xd
	1qPwhMNz0aIKrKIVDbAF/gAxX9B5QIHgrUWpllkigw4r0=
X-Received: by 2002:a05:6512:3e16:b0:5c5:cfe1:37c9 with SMTP id
 2adb3069b0e04-5c5cfe13d4fmr1137578e87.20.1798235698182; Fri, 25 Dec 2026
 13:54:58 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALHNRZ8ngy6dqcjpA5v6=opDyisivGztE32uvNS+VRsOGhuY_g@mail.gmail.com>
In-Reply-To: <CALHNRZ8ngy6dqcjpA5v6=opDyisivGztE32uvNS+VRsOGhuY_g@mail.gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Fri, 25 Dec 2026 15:54:46 -0600
X-Gm-Features: Aa3M54qtXNHahxO9H2nvGz97jI8Og8vCtuaGBBXBlXrpJt0UJdY-j9OlUes05uM
Message-ID: <CALHNRZ_FVq2GV2ZosZiPN3vSVF-a=f_aAx9QAVu-Xoe=JBTpbw@mail.gmail.com>
Subject: Re: [BUG] drm/nouveau: Tegra186 Broken Rendering
To: nouveau@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks to Mikko, GV11B is now supported in nouveau. And using
zink+nvk, I am able to boot LineageOS roughly on par with GP10B,
though gallium is seems to be missing a several things needed for it.
Using such, I have confirmed that GV11B has the same broken rendering
issue that GP10B does. Mikko, did you see anything similar to this
during the bringup process? I have noticed that the issue does not
happen during heavy 3d rendering such a 3dmark benchmarks, but it is
very prevalent in the android ui.

A few weeks back, I tried several more things on t186 to narrow down
the cause. Trying to set the watermarks and similar dc registers to
match l4t under load. Setting the display mc latency allow to max.
Programming ptsa to max values. None of this made any difference
whatsoever. I still have no idea what's causing the problem.

Aaron

On Mon, May 18, 2026 at 3:31=E2=80=AFAM Aaron Kling <webgeek1234@gmail.com>=
 wrote:
>
> Tegra186 rendering with nouveau is broken. See the p2771 video
> attached to the related freedesktop issue [0] for an example. This
> recording is via a pikvm and starts from boot. The bootloader logos
> are fine, but around 33 seconds in when the kernel starts rendering
> the LineageOS boot animation, there is intermittent breakage.
>
> It has been suggested that this could be the display clocks being too
> low, but all the clocks with 'disp' in the name are set to max_rate
> except for nvdisplay_dsc and raising that to max via the bpmp debugfs
> nodes makes no difference. The rate of the gpc clock also appears to
> make no difference, if anything higher makes the problem worse. My
> understanding is that gpc is the only clock that the kernel needs to
> touch to scale the gpu clocks, and bpmp handles the rest. This issue
> also existed before I implemented gp10b pstate support in nouveau, and
> the subsequent devfreq support.
>
> Does anyone have ideas what could be causing this? Or anywhere further
> to look to debug this?
>
> Aaron
>
> [0] https://gitlab.freedesktop.org/drm/tegra/-/work_items/10
