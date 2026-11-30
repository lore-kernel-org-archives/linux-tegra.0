Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031386;
	b=GVle7VFoFKpfiTIVEsRqWZFac5xKq3Ka5ZlXk1oxOAmUnVLYXPRTmgVL6xQrFK1fOdG5
	 fJH6gunbue03+CUXnKkL5S5xXhFxzuyeCg6vIMJbiCuMQpHKki1WRB2X1d/i/d4OvAGOL
	 OTIXJjo40zNSLglwgjv649tlp3ga1SxrwGsrAWEQysa8I9vyAYaxrHR2sHP+L/Behsm9B
	 Wte+DqA6/35pcuZs/c6HjjbH4MYwJs+VMcODFD5tHsQqczGtQ7kCWs/yMOAIFqiDxLJae
	 xgWdLoUvN7hHE6C/S6DZ0xxkB3OYyRydMeU5wyulbCGp9RGwFtYNLyPfE0d6Mn/9efA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
	b=x+URQgX+PSZtRmR0PTy2EBiOXIpaFz/3C8FmWHp4l0fDDSXpQ5DSXHjcH9PfyWfpOKpE
	 e7X9KFURfVOUNj2N7AOxqWGsawzwjHM8aHbMYxpxzfjWhU0qNuPqktGp/vpxpQ0wxsQ3r
	 hoL2UsGYhCkMMmXOQGQnibvIrMWtxvKOFbVh8t0Nj8hdwNJRJrWKyBLEwAkt7MiwH2yFi
	 NkVCscx5+BR9kiAWf3cmu5MG43bGYZunnpFLzo2/JHYVsl8upu0gBpPBOR4T/n17uc8K5
	 iKi0LR/i1AfN+cAL2ZwRv6o/CAf4QfoxrKvd5NXJwZSUgt3D54H5l4Cmy3eiHrnMY6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9spRbXP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BCE606A33E
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 09:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BCE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9spRbXP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so92777645e9.1
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 01:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031385; x=1796636185; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
        b=l9spRbXPZQqW7xYlyQhH/HoPFEwIjBhh3B6NoanF3Na5z/cQqN2F9nZ6vH0tmsF98i
         s+l1XzpQL7TgUFWndJ14FjXyGgXke4y53UpRUdXcvKjc6NbYBIuruAdc5VDgPyzLOXDU
         u5n4IRNFPoNOZ3JBND2eRl8mKKJYe2PSOLtnwdFhb5yyYBjZIm3bYEg3C9tasaHgLwXL
         1Ccjf063zzy7eYCg+BXPr355zFixwUqpuY7yHXoJgavtzp7NsWwUVmuNxHMXFWyQ5JJD
         Isj02VxFaGf4pQdnpB7+Ypn/snGQzPL10izcIiIJJzSjmtu7Rn95MlmBoKkd9LYurVtG
         3vPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031385; x=1796636185;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
        b=hl8hTnTMosKtylDaURewT70uD2yZgy+fOzBpV2KtDqBEGhIoZ2UVQFYylMXBOsijok
         zuNUPbDTNkpNq4dmfjslnuIwqBMHpq0c02RPq7HPPO0gNf7tKLAWiqPkY/I58Lp315kb
         30uL6ys54mpKwVtkmVlwN66M+GUO3DaMTpzNWw9WlwRZ6FoGPz/ZOvMKvwfzHdjNzD8y
         Vw0sBiZtQ1R/3Gg3tSAjZm2ar0US4tpK1UT0SwJAXOxQnN0dyixE3YiFjLVX7NtLmXjb
         E6QrRHUuDwy9LlR8BDnbavgHT551grWb0wQjD8ClFkpLFDnxeac+JYCjr2WibPwvRw0c
         KWCw==
X-Forwarded-Encrypted: i=1; AL+hErEguOl8M4P4bH9oIdtjKopTiqVAIFxhSZ+MutNaLTKVQXmML/suh3ntG3e30fxeDoxG+CUVhAWXmlr6wg==@vger.kernel.org
X-Gm-Message-State: APuU4Z80njoYZdpo1w5z62qiZrbIr9v0qL3FMuB3F6jZ97+NsSIGAsKS
	2/hVgVZyJqGvxTe5QTCh9+a3O7tGDDvo/UzyCdVCmndijQMYfzZc8IeX/jr8zbmNb9s=
X-Gm-Gg: AZFdTZdlsf1S/Bqu+yw2K+vKZ1hTw/XoLjGln4HHe1wzsccof4gzeehkPJ3/9JSHmTi
	rXDOvHG4hCTMrwXyTCRSqWX/Tx8yx43cc96HcnBq4W76Sp7pySDdbBIdQootlZLq87JvXoq08J7
	2cCSBNkAW/8ok2pZmWrvNtJyH8J39lSW7mtZEzy1re06KSpw9GloNzkt3Sm5DnIHF3+v3tXeFpq
	SDTgZOiTrK6jqYaNsDrN0t+sS4SU4bGppr7pylc4EHihkaRN2wr2219OQiTLFF91FTO1eGqvVny
	kH1KTo1anBepo8zE1TS/KDJxkldb0YqeAdaDWuVN6cdkyAlP5TGEZGCxQfd6PIELbnuMY9baimr
	68f8ULdHBTxu9/vCz57K9FNQuYxpKJJcG7OoriXaMEYfgHkOyXDJKIz/AikGlaBx2ipKAJ9YiJm
	32HRI2NM3WH6By2MSUAt3+xpYA52P+5X1n5iLhlEXXRmFq+ldKX6VSlCvBCp+kQ22vwiE56/Wfk
	QVKVykWTGUvT8ICsTPoq3JjDHkSWDh4V6tYJ5rb0il0mORnnwR7xGXOTzvjCvhzY2LtWqkcD6gy
	cIIT9kecWGzulte+bVufwrxZbZKg2bq4qoAXSG/Q9Qurk6Ob7FLfTX3vHSAICziasmRc1jlyMmH
	LOzviauL6WCi5S/WD1c/YtHtUuiu3qSlYoNLK
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr623049935e9.3.1796031384768;
        Mon, 30 Nov 2026 01:36:24 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb90660cb4sm901500475e9.2.2026.11.30.01.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:36:24 -0800 (PST)
Date: Mon, 30 Nov 2026 10:36:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Henrik Rydberg <rydberg@bitmath.org>, 
	Svyatoslav Ryhel <clamor95@gmail.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] Input: add Maxim MAX11936 touchscreen driver
Message-ID: <aw1DBJkxptRqqwJB@monoceros>
References: <20261129-upstream-touch-max11936-v1-0-6f98b121b56b@tsv-stahl-riesa.de>
 <20261129-upstream-touch-max11936-v1-2-6f98b121b56b@tsv-stahl-riesa.de>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lgf5vtx7a63axtlk"
Content-Disposition: inline
In-Reply-To: <20261129-upstream-touch-max11936-v1-2-6f98b121b56b@tsv-stahl-riesa.de>


--lgf5vtx7a63axtlk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH RFC 2/2] Input: add Maxim MAX11936 touchscreen driver
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 07:54:49PM +0100, Patrick Fischer wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/spi/spi.h>

<linux/spi/spi.h> already provides spi_device_is and of_device_id
without the additional headers (and thus build dependencies) that
<linux/mod_devicetable.h> gives you. So please drop the latter.

Best regards
Uwe

--lgf5vtx7a63axtlk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQ5QACgkQj4D7WH0S
/k4f2ggAgrYCiVrReBClzX9tXpyN/Z1+tT/fvYHL7HQWZLv7l/P6RWMjxgt7F8NJ
k6WiqxVTjM7xd9xKISGPsOfOgHcs7yvCosT+desh5mpes8TWqfRt1S36xwl67uKQ
ab68V0iP/bG9Va/qdsjbcKeINVyUbhUXYzeVBmgH8Fwr0gVLmeftekGsviqb20P4
qNW2iafXCeXZ4q+kEg1SAkKd74g1ANyLYW6P5mfIwLEltW+CelVBRTIH3u7Xcick
b4n4/8Gn0qxffet34jwmLWGnWcwKapqIe1VFwrxHifW/9RhgKPxZrdKCnpjcJ8Vy
7XbGYIDjOxstZMx97fD3DqKAlQbm8g==
=2snB
-----END PGP SIGNATURE-----

--lgf5vtx7a63axtlk--
