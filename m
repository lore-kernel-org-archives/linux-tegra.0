Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797177822;
	b=j8TKUfKunGez6ygvOsfKxgPYWUAM9J/Bgq+AS3hNOfQFNK83C9MZ27v8d9cfeRtEz5Aj
	 QP0J8in53SmGO2pZ8/yxS6cnnaEjoW9jdwLRTOjpEJAQpU5/cYjhiT+L/vC/Ui0Jn94tf
	 NW+c5QiShwZkr+0BP2VeyYIQr3abie/IrSskIUl72jhm/Rzk5ksuIGWVZ0RLKwAbZ3F0w
	 u+/oGVXRKoIQVODSKU7h7qUu2r+ioAXvp7lUEjXq5qwHxT9dWb/aNFktw3NG9vlYMj+CN
	 qEsF+vKwgIctwxqMMSEvtIZ1zLwnx7/ZxpCUee9/LL6jkY0m2W2RIZtm87mDAJNlpiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
	b=JbsxsNL808Jo4su4bHNzlGwcFey554oPDnbaOYwBuxQA8H6iKfD1pUmQgykwPecBq1jD
	 F3fbFGRHv/YE63HgGbEnjyOeo+UYRM3vmvoX3Gk/vbJWBJtjnS9rNuyhHBakRS7J9XR/E
	 we1TFibhK720OnCv4cwnfp2gQcO7zE45h4MV4akmMnIKOn2kpasvwJQec3vdmgEhNxOuB
	 TExAmMKA+VenNWeMC3WPE5hxPeJR5c43nLFSYDLiWxP26bnyAjjW1Z7J0BnCuLPO73ULz
	 n+Hd2S3Ukn2inEECXMWKcKtBQTGnhhfRr+6998TBLUDSfEox99Leb27j+dZJDvxQcaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT1N3fm0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3979A606A338
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 16:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3979A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT1N3fm0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so3871734eec.0
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 08:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797177821; cv=none;
        d=google.com; s=arc-20260327;
        b=sK6WeYJrMFLWXxuNjtmxdfoPwp7NU7UwKFJ1Xo/0md2Fli3NQ3xJlhmHIRElHC459M
         KEJ46HVdN8zPpw8P8zYCsmBLONmFH1osOVfU67+izMwCjt5US/MWuxQ7lrWLhxEW/OeI
         m88mXnw1EDRLtKAqmFkBQQwydfZ7k7kZSzAjud1Z35YPqtnmQ7btObm3AwbnSf+96dOc
         6auD/fet5AI3AsCR74N4XYC75X6cTuZl7XoUT3II0ifwz/TIbGpJ2tkCjPuiWt3bOmtS
         TnWup5JUk/5mq+rsvKfdfYUJfL6YwB1ovUQrBaaYfVTuCubgXVSLdVKohDXzbwuWhw5F
         tNpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        fh=37zJMtJrFF4ba+WBz+bH5q+u5qGRHnE0c/Lxqns8/Gs=;
        b=JzdzWPqptjvytNi3RdsddhDNq2HLaRXm98PXxDrGepLw//Xbnaw3GfKEaBlIe+G55B
         wr+S/Cazye1HKdlAFzdJjKYiN/afYp/a2DY0a8XWCGgJ4N8E9V/eOn0PXC27WCGjojTJ
         nzNkaipO0VkPml6WaxkLSk/H1T8Zgo/4qZ36QyLSCIvsuSxMTZy3ztqHIjS5tquYsASy
         JVT15GblXGlVrWhkOKKhu4TINprEpxGXswoXwWVhyLnTEdx8lLDdYFCoJ9p3O8P/O1Vq
         IL8xQuQzrYssi7QCWxn6asqideBPKrijrdB8HDK9AQ+EZrIcZ7xvoY7fYK2oCvh5uyFU
         ttZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177821; x=1797782621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        b=jT1N3fm0IVSYHcjsrJF3GUN3s64FN7uytBXKkeb1OVyl4BQrcdISEjDHcQE3wmXIe0
         bJsnRbg6BUMp+Zg+LI/nUqcVdUCf3I2vZyXfMMbL2GnAP7tCAiBuewlC8KC9v1oxC+kB
         5oUFdKtNSy2+wjSMXYEqrRZijkL7J6o1cp80PDm2MekBsisFzoZDrVlVtF1+TD6ThQ7h
         pB8M8mEVF2eqZt5PdzLIZat9wkUrAW7Hs9l4qhZq623ULhNy0PXRBaF1OPhcDf/haG7C
         9U3kpyMoBf5DXWNgsdXX5KzJAcNDdHgBEQkYMlgQ0/mulMDUOSQzH41ZjRCQf9X5+b8c
         AGTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177821; x=1797782621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        b=CPkYbw3LPMtvNp5AW+DP6eTGTMVs9mAVVEC60rqjAEbnUnSbf99QWP+zOY3tvBNFgV
         Ss2mlrAfraMvDOkf+kz8tBkvVsElvhYaR6E2PiUEUtVcIXj7V57fdojGez+ZT+WLp3t0
         NKWRHGHs6IYMkebpp1oz1KcXu3GvnjhJMl6idxZjurXZezZN1uNHkJyxwSdViImb1YCE
         EvOwHx326/003RH46NFmuv1byPehSZUA/jkQzO9jmIuuVImiy4cE8eGMVIxV005RqWen
         JW++IM9IfCFxF3ouHw1XDj7pDHcphdGzQWAkryIbyGmp1kg2v31Xy4hDoT6EsAs6gyTM
         eibQ==
X-Forwarded-Encrypted: i=1; AL+hErHlIIyiCjs0ax091sYYoks25yMkaO6xL8Zcwr1hA5TmZjT3ACOU5sdC/yV/WA6konmIzEjQhIL/5s0jeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2NbokavZL9bWrwq2MTDe8GC0+W2057afKCQx0lw0r+BGhy6ML
	5KIFLEhIHqvhVWVHgRtiqkq+Y6URCJUSbTZwzU5cUJq5wNTXrlCYZ024PN29tKTlwZmbXN0msvd
	Nv7g9mNi20ICdHvKiZywY65WQ7+zM1oI+1H8Z
X-Gm-Gg: AZFdTZdVDQgxxSgMzLzjxsodpKPunn9AT67Wb2JEaHxBbqZUQpjNf3UZOShWKt6rLWF
	4xBrk2OPjEGLgBQt5nihW1sdZH7bCmH1+/LGnNvDdfpwINqrGW7g5EFNEiuz+18ejaEE1RgD39l
	4xESrCk1k2qijO1mCmmHL5y54+n4Smj+gABI4pfwjCew8iP9BsUuKEq/pWjgkj49G1GgwC1MQaS
	X+QSZjnGafywdDs73CJgxq4WzI6xVLnfpTj/Vc+vZymA8IQROLUDxIiAtRFGy0UTTlewgB65JZw
	nABv5gqRGQ1r9LNyTL0LDqvmdwwBgJXxFHdUzEdqlOmVd2rMhqc604nphDkKfI6Q2ltVEwS3wd8
	ws/ldmePiVeKWEkfCOyHOMM4L6B5jibo/SeHi5NXnazXR9MOI6dK9BlaZsHIvF4pOsoEyat6QBb
	baAgVme89uW7LQVnFG61+1dTqAgS2BYw==
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-389fc97a7c4mr4790697eec.33.1797177821212; Sun, 13 Dec 2026
 08:03:41 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com>
In-Reply-To: <20261213154802.5990-1-sidchintamaneni@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 13 Dec 2026 18:03:30 +0200
X-Gm-Features: Aa3M54qNbxZ1ucP6yvXfG6Uo8QcdcEUzBW8ZW6O-IqYb5aung1P-QOeBKp7a2zA
Message-ID: <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:4=
8 Siddharth Chintamaneni
<sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
> if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> property, so any Tegra114 board DT that enables the DFLL without
> providing its own nvidia,sample-rate fails to probe it and gets no
> DFLL-backed CPU DVFS.
>
> Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> tegra124.dtsi. Existing boards that already specify a board-specific
> value (such as tegra114-asus-tf701t.dts) continue to override it.
>
> Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
> board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> scale up to 1.9125 GHz.
>
> Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
> Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts/n=
vidia/tegra114.dtsi
> index a5958f3a965b2..74c35fa3a4187 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> @@ -987,6 +987,7 @@ dfll: clock@70110000 {
>                 reset-names =3D "dvco";
>                 #clock-cells =3D <0>;
>                 clock-output-names =3D "dfllCPU_out";
> +               nvidia,sample-rate =3D <12500>;
>                 nvidia,droop-ctrl =3D <0x00000f00>;
>                 nvidia,force-mode =3D <1>;
>                 nvidia,cf =3D <10>;
> --
> 2.50.1 (Apple Git-155)
>

NAK, nvidia,sample-rate was now added deliberately since 12500 rate
may damage other Tegra114 devices if they do not overwrite it. See
here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/
