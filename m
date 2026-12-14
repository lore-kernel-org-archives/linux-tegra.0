Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797208325;
	b=bK7lrU3gADyiCFNbIFqF96T7uwMK3DJrp0pD1fX47UArrgVjDEyh9G9LWL36VFx724dr
	 U6a9Nq05Y8NJXBPDaRPNfAuFYtlbC/EisD1Dpwdhptx4rZ5dyoXOltS66cozWB7YZcXWh
	 26yx2g1cpyhcMEV8gFoO2Mi1PcAoxWFTfJAGmBXo0NXYYWRxvQEEiTpaZgFlZ3xU6IM9B
	 AuONhmc5Kywdn0cNKTIotUO//SNLhwbs183/qwmkknXYhSa6u77hP8MDrOZy3NEsqIcht
	 MCgPoWFZc90rUtyV9HgBP3xgKAJzMv5kPlV8C3XiFoyZsWpoYVUKrqB68P9qGclAXuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hWsyQyxC9hE8PJfiEZhFNjuNyR8d4GAeyC/MffoSzx0=;
	b=MZP1jqAPJQOVLI61RiqtAiD4rKKzWAoTLWf0u/3J1f4FQ81r1tOiG9TeX8CAwl23NGS5
	 CcNlHRC922bCIZsLDXJsBufQT6mF94wbYtpJGlx8m8ZAT65+6RM8vRZFGCI3DirNLsWhJ
	 s+kVuNW+nBln3daEC03yOnUeYluEA6YbHlvewgXqxogt6KRYKZT/f9dLexDbvNEWN7kdz
	 5ldT9X9LLsHbLoq43Ghlqt7LoxURYr/i+sog6msoGLLNRll2GAUFUVRVvTgzTGlQEJNDN
	 XiJIeT2bk20XpSmfuiuWRZp9H0EpyS+i7opGe1avIwSAQ3jAm7KSGJzMRF0XTHbdkvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzQ0PNY3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB02B606A327
	for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 00:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB02B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzQ0PNY3
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71c60b5442fso806103eaf.3
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 16:32:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797208323; cv=none;
        d=google.com; s=arc-20260327;
        b=T9+uVw7LNGZGOWFJ5h/vM1L6SbhiYtp54dPUFSTP2HXpvjoaJKr1yMrInkZXd45Xob
         j9tAP8b/b6m+mq+Fjq2EibX+XsF3VMfwParqfDLA6GrQaBTW9WTStmIV7DjRcBYviMTe
         nm9LKGjwbO+U1MmA6cfhrwvNUcoo/hEnj84V6hk7WWpz+F22XvRZ5yW5Bb94qoKtxOdW
         CjWnUzY+1+wPSnO4IA74KJw02aZFGtAxN365q0RBidfCohP8fneWHXamEjiwplAzFIsr
         Z9DlJKNHYFplDCSeXYOOe/ckIXPFTgKCkPdcVEcdpgScda/SzAOOU1xoWc12wi4bvNN8
         6GSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hWsyQyxC9hE8PJfiEZhFNjuNyR8d4GAeyC/MffoSzx0=;
        fh=bl8DsZTR4/DU8oyqAzQ+czE1cqJYJ6m0gpuaAK8gVq8=;
        b=c9NwsGTY+3gB7+/aL2Nh2YNX/O7gwJSxYsODmVFerVNFxwYcHPzgcdtTMcpLPViDAG
         Ossi1uV9BR4IWgO/tXn7rjFI1ssEd63Jgnmg9BePbDJWR3zsyONgMBo6Y5yZIxe0Ru3w
         pIzln0f5YtNzunKnkFd9peFDqvHVATxSKp3M9wXLc6GtgbrWrgJjZcYy3UodnaXjVXfo
         GCIlYd3o1fkRgWF/f37e2+2w5N4H1HZLqsrkvLpFsoteTbC/G/NhGGUJyNZz/JKlTk/G
         IcNiXss5JedH8oj6+8EnmteEDoAL/SDgO3mTb65fCh4F8y0EOxKejUTZepVDmFVsY0jc
         sGdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797208323; x=1797813123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hWsyQyxC9hE8PJfiEZhFNjuNyR8d4GAeyC/MffoSzx0=;
        b=RzQ0PNY3KKJLNkZf/SWUdNQ8bsBR5lqfy9wTT9hRM0+/2ppiuVhuZDgktiFAGc6Iuz
         f7fzOlIaaBYuBoum7SSZjA9cdj9nCUFHed68ufc3eqCxUWsueOjMc3RB8oWJ3mhKO36/
         EKFiIpPXiBVyAT3iDqHHTrUCmy0ZH3kHAtMHs7ItUGB+gRjFG2QMficOnyc5m2nIqSIB
         VLRfVKwpHARMijtxOGDcFc967HOpUQXG+/Iw1XHLY1fRiugU3uzr+ODZdlj77dG2ex/y
         2gVTl+gmCNOb65V5GGMU7twt5qXTISn60XAX7AM/5rAeDVgtgCi/bMKT3TizvL2RxqZg
         pmRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797208323; x=1797813123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWsyQyxC9hE8PJfiEZhFNjuNyR8d4GAeyC/MffoSzx0=;
        b=W7pIHru6L4TZv1o40EDV4HZqQscS0NmD/yS4P5JXxXHm3lJq4Hx6W9Ts2POsnjI84u
         6Rcnt1urvlBvT75iJf2szP+2Fv9qGLt0p64tX7WVV7zbAxnaWIHu33uhCqsZXWl31Zh+
         XT2/p/93r7fHsnrThQ20XOZ9mJNLmkjREpeRS55MAUtQmyNqJk7n6iq0RQc9Slf6uHlK
         QwoCx2MNVaU9W5CIPeiCIsywHnYB1vm9gbperjsIZcN6Sqn/CfjJ9jw0DMuW5Ygku1br
         EzNobF1GpQnmCN5a1wdBJRIdaYqIQEUbncqiQqmhc3ygvewTNOnAiXB3tzaWVamB2GEv
         HZAQ==
X-Forwarded-Encrypted: i=1; AL+hErHlj03sMu3TXPU+yP5E41LdSQ3cs/7HtCfDJgrxkS5eUw17LDdBmY82jlJf/X2ZIcHxkZ6znUhivIDXuA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9xH25BHpGH12/xe3KPWLqfqMTj7PDtxSm0kQeTO89rpPjkP4n0
	nYYkMBLgrutUwfqkWdZjscb1O7wHXD/TlbrEX7N+RNZaIwUgz5ac7tglrYdql+T+FCBrGWvIR/L
	lnuN02sVylt6JZWR00FPEX7XjUWUrY/A=
X-Gm-Gg: AZFdTZcD7T9/1VPDeSN03yZlQN0B2lAAorR4JIIxbrHx0E9M7G1Dw6xQseTinCJPl+z
	F3eYKsY/uoJmp22ldOXTfzuDrj3DzluQLBnoVboZdUAd1wraR3U5Npls2nF7GHWA7WlcX4o+HOy
	Ji/djeN7tYsd1B8TElOrDOT+r/jY7lDwNx9PiPVEnWzKXeE1w3T2NfbYphi119DlbBMq0IzGFUn
	9b31FEycRYBBObFQiAmjDhiinfTytweuFX0AnhVvdkJvTnQ2gaxxl0HsGgfbDCe8N/WQPFDZkJv
	zrDO8Wu63TgIvq9eLQXKXqbs14ipEfI5HmAvpPqX6w60oszmeJiQoSUFQO3oFeWHv2J2gpt66PG
	AFcmoPHHTBIkNFcstbbagYsbYtd1mgMmEb/bCAtzCVwnq+H3kI+WgyytPh/nZPV1ra2vBcNsHZj
	PReouYwNzFKNZiwaIJ4A==
X-Received: by 2002:a05:6820:188f:b0:71a:fbb7:da20 with SMTP id
 006d021491bc7-71c5fc95652mr5616707eaf.58.1797208323565; Sun, 13 Dec 2026
 16:32:03 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203083330.3300442-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261203083330.3300442-1-jiangtianfeng@linux.alibaba.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Sun, 13 Dec 2026 19:31:51 -0500
X-Gm-Features: Aa3M54pAG1fahM4rqFEpExiwLYG5P5phybnGmsocUcSqVBnmOC6hjPNa7HkTPKo
Message-ID: <CABb+yY1MSM6wG-USDEhbnKJ3c1mEJ0PMjk0AJ82yPT1UVO5V3g@mail.gmail.com>
Subject: Re: [PATCH 0/2] mailbox: tegra-hsp: Reject duplicate mailbox clients
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: thierry.reding@kernel.org, jonathanh@nvidia.com, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:33=E2=80=AFAM Jiangtian Feng
<jiangtianfeng@linux.alibaba.com> wrote:
>
> These two small patches prevent a repeated mailbox request from changing
> the state of an active client.
>
> The doorbell patch rejects a duplicate request while chan->cl is live.
> Using the client pointer rather than the channel pointer alone preserves
> retries after a failed startup while keeping exclusive ownership during
> normal use.
>
> The shared mailbox patch rejects an occupied channel before changing
> mb->ops or mb->producer, preserving the original client's direction,
> width and interrupt mask.
>
> The failed-startup channel-slot lifetime issue is pre-existing and is
> intentionally outside this small series.
>
> Validation:
> - Independent static review found no High/Medium issues.
> - W=3D1 tegra-hsp.o builds after each patch.
> - Complete ARM64 Image build; size 44,833,280 bytes, SHA-256
>   f972a099b2da6e801c41d25558c3803af604bdbb1113adfdeda931b6e94e0d28.
> - Fixes tags were verified against full repository history.
> - Final patches have no checkpatch warnings; only the submitter's DCO
>   sign-off is pending.
>
> NOT_RUN:
> - Repeated client, BPMP, startup failure/rebind and IRQ runtime testing.
> - NOIRQ suspend/resume and hardware fault injection.
>
> Jiangtian Feng (2):
>   mailbox: tegra-hsp: Reject duplicate doorbell clients
>   mailbox: tegra-hsp: Reject duplicate shared mailbox clients
>
Both seem like addressing typical AI paranoia -- one guards against
broken DT and another a broken client driver.

Regards,
Jassi
