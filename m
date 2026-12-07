Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605592;
	b=suUH6FRDMTLEadeFs61XmJr0J8CT1R8b+HomrkgDuI0osq+rVQd7dXurtecDX+USuxwm
	 KFBw9pgOebngUru8SPhqbZR9wstPh9nMAPxIn5yFZzkDMcGQRyYNiSWUJvQSo1nWsuPJU
	 K7ICF2uOBmBVeRYpIwubfk5VFpVXm7hmu4ZqR1FPvkfRzbORMiNsAy15kN58KbNWa1Gcc
	 xk2+liPey+cVfnLcjKJHACy/YvYZtdKzWmJw/XaH2LdIYWzCWelmVwhbcm0jfP1nk5lAK
	 bb6SHIpNOyHNHZiY9yzHR3rbycRnr85P1GYwOaX914okq7eGrHQaPAPyF6Le9wXxMzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oWUU7fS16j+vD0ZxKkMXJDcFpIkY2+ECU2uV/nNLOuY=;
	b=iIhtBfll0PpGZnK2xGQijnz+TOODwCaUpr/Mo38R+wjHx2ov8AExYMZC1MqPPB48Eydt
	 rOMN/X9sSJnu/ZtXSxjwLhynYRLGKtgx/SCOExLLut5FirVxxCIwJQiUPczwfQ19oumeD
	 +SX03GmBtWOu0OJnZ2LucpjeTbEbkk1d3UnhzzP4mOXum4r6DpMmJNB5PcCYkBAROw+YN
	 M6ndetyrDM5rjgyoRw5fLzx6VSeh37VQKSnwN7zNoyPAaqwOEbLGMm7XuMxaMI5gULxbl
	 0GuSFWopwpkKVdzzQ2HkrqbqWkn5mL2++nMeiPGr4DCq03EXgRJ1PO3K0Ah5XXn4Ndg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne75cg8h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D41C606A332
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 01:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D41C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne75cg8h
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1383803fac.3
        for <linux-tegra@vger.kernel.org>; Sun, 06 Dec 2026 17:06:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796605591; cv=none;
        d=google.com; s=arc-20260327;
        b=W7zP3lBo7O66Zm7aPysGGOpUBG8Uy5KlrmNBYVHT5fpRHUY2Fd/PlFahcv1SotjUDO
         UhtxNZ5rMgEP5wKaP7Tduc94sN9sVAOemXgHjGucqTwsWlPjL5CfdkMdh4yatB4mhPgq
         zZsrPeOQPlyoqypZAL58qXOEd9itJRM/pqHHFF3Ps4+3TxynHlQx4BC2TDyk/3mUSeKF
         7KqS0GRryWsZ9z6CLsQrq6RHo1olffkjhoxSxHUhR/0/m2pjl0ZecOtjQe5hKQFh9nw8
         7dOgCfDQTUjVAFidiBjTnaJOPKx37lGPZjGt1XsS/yGIMbOGvAmR1+N9Tq35mK5uAnYp
         doTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oWUU7fS16j+vD0ZxKkMXJDcFpIkY2+ECU2uV/nNLOuY=;
        fh=hw8p8xF/oBpX86/3A/CKBLFAAoidL2bp9QsmsI9yuC4=;
        b=AhEmrl5cOFTqc1mb0fmwrU2j/t9hVQxHodldOAetzRRHk/NIrGIZMwAfDVjbTBx6wg
         yI47pNFWVd9gguJV9H2vVkLUIjXQtskMH/IIxBJVlB48RRM9SvWeihhPDieipewU+53H
         WHz41SSj3KCVbhj26TnGxE3jWU78AB44hKtySPP/KR1oBW5g/nBU7Bw9c7+YSf3NIZMb
         Jk5sb8c/+48m3swr8bc4wPYsVyyJJ6SfaoH+Sk9s41Fchuuu7sexye/AIEITOIKblVXb
         DKbx20V7BoQGJrhdFZR4jsCW44L7+B36TlW4174m2slj+kwVLwET+GVMyBp06ZzZt1RJ
         6L3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605591; x=1797210391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oWUU7fS16j+vD0ZxKkMXJDcFpIkY2+ECU2uV/nNLOuY=;
        b=Ne75cg8h7oEhmeuH0rOCAzfg4gFf3dPCH74d2zK5S+gGb1q/mCF0OzvNcE9kloRsrn
         MRkOcs4tXyoVj017OpHyMH3BCu6B/vazZkKjWLP6nQ1tjHcs2c7uyJZsimSjqEcrSnWc
         xixloI0gZfdZkvZ8HgYtT+xQwP0z2oDYXW1j9/AwCQlXaHhtJ6dQ0AqAfRV3QELYPOar
         Mn4qQPNytKl0/Q3NBJtPS9O9IjQRM7+wXJFqrfw0ZQJTaURRF05tP8ru/PUvoQT+01EJ
         hZe+u0Z3G/LVv9Gv0YXYG3gKV1yLr4WE+tqhr1zXsJGJHphnjarKCi/gBoyoKieoHGn1
         UGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605591; x=1797210391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWUU7fS16j+vD0ZxKkMXJDcFpIkY2+ECU2uV/nNLOuY=;
        b=2yjL4Fgg098R9GF1iZua8K7DA0AbCbtTnE4XzFjYVI5A2OZr2wD0muNC1CWutP3BmP
         R5XfQwVhu+AFHF1N7R9620bOLpFShQF//XQjjkzJk/DayziZ6k8Q/xYBcfdi1hN8afq9
         7sEjoQGbjuSxV+D8AyqNA2NPr6u1jkPKo/IiLG8LCMDJ87qqxklkkQG0v5aLoKQF97b3
         R494sfhi7ckI25CWseKm2gxt1DwT6Zi+Kzsa8zxnn0H+HHS433ZEHKZdga3KuxyokGIJ
         J2TfDGEtMWXc4rhYlhgBT75OLM7VHsDcJWt6za8K3/8HODWquZi/GTkR4iaXy/0GUruk
         Yqxw==
X-Forwarded-Encrypted: i=1; AL+hErHS8VPTFlMt/Y4CoG7PYs0sPIctMGLCH2RTfqu9tXJwFKcg/WqQiaUgRwKG6I7NKGE7sS1ITC3B56SVUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAMt3lSNuxeqbsa5h8UyQUDthtqb80xCQ9/KfcRklxuB9t+xnZ
	+4ohdkYdDd3+i404rlpfXQhHHX6DV8XPnRk1LulgD37qBfe1aF+qkNTvLcAjmT09j+2iiE9xU+y
	PjtAJkwDo+0vLl7NcGZqBv3pIZOlHKEQ=
X-Gm-Gg: AZFdTZe9I5knFn2XFCL4ueEFEPdZqPcCp9mYRJIqL8sp2GaBPsppR8/EU8OKjQKuMJQ
	VNzsK3IyJyKwGqg1uyHeud1js0Q4qeqWrZPZzIUMagvRGD2ZL6AE+M+fiWr05ADB+7AAqDZvRhi
	yv+1POXbkM55qUxjmtM7d6xQLQ8uK1b+sMF2nH/CgkmgUF4tsgTA+GDD3/ZD0EaETGpoSxDbRN2
	AgkyICiUfrqErxSgFUG8xHq1IhZ/iJHZ8EinorLTUVexxK/RqCjUrnoDOqKnvXCD8lo5KnDTHpw
	7ZgJR4TJNhMgNrnz05DyiZVywTlK/SJ6+0aZEJ5zaqPfUbMjXjOpaHPngVRQRDkeF+uj3DGw/yO
	35uYkICffE0pjGicLG7BQysUVrlxyv3D0ZMu7XiMtFqfVf9GLM/wsT3xKG1RmY4YhlYK+lmPL
X-Received: by 2002:a05:6870:5390:b0:4a6:d647:9bb3 with SMTP id
 586e51a60fabf-4e3d78d2601mr7409392fac.57.1796605591272; Sun, 06 Dec 2026
 17:06:31 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203083330.3300442-2-jiangtianfeng@linux.alibaba.com> <20261203092937.3428647-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261203092937.3428647-1-jiangtianfeng@linux.alibaba.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Sun, 6 Dec 2026 20:06:19 -0500
X-Gm-Features: Aa3M54rERu_QNeof7KLVN8HkpuKtVOMaJzejycJ7K8JY4ruphwe0U_M93F_Lwa8
Message-ID: <CABb+yY3Te19tZhMdpSU3zgDotw8NMcyC0n1wPEM+Mr5ouHMq7g@mail.gmail.com>
Subject: Re: [PATCH] mailbox: tegra-hsp: Reuse doorbell slots after failed startup
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: thierry.reding@kernel.org, jonathanh@nvidia.com, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:29=E2=80=AFAM Jiangtian Feng
<jiangtianfeng@linux.alibaba.com> wrote:
>
> A failed startup leaves the HSP channel and con_priv bound after
> mailbox core clears the client. The next xlate skips that stale slot
> and allocates a new one, so repeated failures can eventually exhaust
> all 32 doorbell channels.
>
> Reuse the existing slot when it has no live client instead of scanning
> for another one. Active clients are still rejected with -EBUSY, and a
> slot released by a failed startup or normal free remains available for
> the next request.
>
> Also restore MBOX_TXDONE_BY_ACK during startup. Generic channel cleanup
> changes ACK to POLL, but doorbell clients expect their original ACK mode
> and do not initialize polling. Reusing a slot without this restoration
> would break subsequent message submission and TX-done handling.
>
> Qoder, an AI coding assistant, helped analyze the failed-startup slot
> lifetime and draft this change and description. The submitter reviewed
> the change and is responsible for final validation.
>
> Fixes: 0fe88461a0ec ("mailbox: Add Tegra HSP driver")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/mailbox/tegra-hsp.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mailbox/tegra-hsp.c b/drivers/mailbox/tegra-hsp.c
> index 7902af16433c..30688761eff5 100644
> --- a/drivers/mailbox/tegra-hsp.c
> +++ b/drivers/mailbox/tegra-hsp.c
> @@ -337,6 +337,8 @@ static int tegra_hsp_doorbell_startup(struct mbox_cha=
n *chan)
>         if (tegra_is_silicon() && !tegra_hsp_doorbell_can_ring(db))
>                 return -ENODEV;
>
> +       chan->txdone_method =3D MBOX_TXDONE_BY_ACK;
> +
No, please. Core resets txdone_method to POLL only when
mbox->txdone_poll is true.
Also this is managed internally by the core, drivers should not
directly manipulate it.

Thanks
Jassi
