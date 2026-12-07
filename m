Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670428;
	b=b1AQ+jOUFZ/xeSyIqGA9MJGpvYGK5IuCpwWxPxNnoOorIDqDonoqQXtvsYr01RieWgtV
	 h74pgMD3KkTL4gKMFluRFgDxew0BNMce6lXXqawf3pQ6YSixJyi+NwnXpMsrFQUWx/EZC
	 +hdlsU7zsJvlllRcv2GRWtPpTH2FLAQ1Zu61tn4rvR1udBoBnbyL2DfKppi/si12CtO/Z
	 ulCjBmAFQH41g9Kf1Dfp3SGoMG2WLU8AjUQJNEXcKvFSBOcZJ3ZlDHReXH8FlCF/cEro3
	 uOcRP6O7S3Hw0dSY7Krk7BSfvq34nnhbQHxx47utV0ded0bvMaG5v+NRtvn9ZUubt4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
	b=CblT8QWE0L257M7nsgOy98ibx9rjFgFaHLFOvjR6/pFPeM9HeujMERBNSvYgZSDXSErT
	 r4V0+rDj73rnjSHUseV1K7rxiqjYLp0uVD4PZRL4E6OoTo+i2+L9Ex6iM5iRKMb5KX3KR
	 20EYjQQ8BCnPIUm95z9MwgfGDmsIv92CPrHQogUDgWpe0q/A1oz4hlBaUaWVWau1ohxJ5
	 za2lT3FLSKlcsU5rIvw+O5eM19rfGkIzvVyEKq3oLnq8u8yFKEu+DHclmbuA02XH2Xan2
	 EKQ2RfYrFXpU3q7PC8YPMC9hRMnYos8KXuNxXVsXY8sVZI5VEfwUn0Tfb9vcZ52JuxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfOp4T0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56F8606A333
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 19:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfOp4T0H
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8149837eec.0
        for <linux-tegra@vger.kernel.org>; Mon, 07 Dec 2026 11:07:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796670427; cv=none;
        d=google.com; s=arc-20260327;
        b=fRlgwALI9ZwRy0HGyUw3v+N7AHYNIvaG2RUWgZzR+AIUjBgRbvhuY8ASMWNpI438YK
         Klua2UfqA13/VHBLqpcuQG3GiWKK47OSevE6W+5sHU5rOTTiTw5FSb2W88gya0b0m9MA
         yMsg7c1pibdXHe4vK1U3aBe3YdGHWqLEihHHCzVW4M9+aS7pCBZqgp+jXcdwze7wN6x3
         tMi1hNzVfLDl/fRsz2w4s3+GWdvhlLio4I1LanWGdv5zlxuL3ud+KTjyHGFYovmdgW7o
         W2lJaZ/rzAl/ovDlSbpbOzYcUbmTFcKRnnG1H5qfqV6PTpKJuuGzGueuA5Rw0PCOCy4I
         b/YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        fh=W36aFDOPG2MtYXbajHNHetQI3zf3tPM5kSe2GnlHBlc=;
        b=UTsdkqVRhMxfsRX8Eys9NWDQdUvKk1C1S9p5fToRHrETD19AaEicZXlG6U6g8MaiOg
         Y3d4+zhUe0R/8OHd+uAn0mF7K8xK7SZ5iP6XndrFH+NiQ1NFcEU3fouGr8bArvlOAJdm
         V3DXW/OCT8nGtVWkh6pBMEfywKsZZ1iQEk+uUOOL+REfPc2yoxsJ5GV9ewdg7MflnPFk
         n5n/Z2vMLszmumKVXDFTs0ns7Ebhd7yQnQHA9N4DTxYVD3fe684kX9uZOM/vGm4M5Z0h
         IQ01v0NNz3kmr0SifpjVuCf88HWAxy0qNtJCpHrW7GXYin74Vxa1SFEQUlo/iDerSJGs
         Bxwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670427; x=1797275227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=ZfOp4T0Hgi3/t8eJhShlWzwh9asvK5UzbvzIXMzdwgmI0SaH+1aiW/zbs700BLG0d7
         0YBm6YbDKO/5a3jjMeHJ11BBJbHk/rsxYgULPMTyfSgqnbbzTuVtWUyCyLB3o4m5hJd2
         gbPQhVXtjj7mGEZc1Gz5thXqBs4T9aiZZnWi8xjUDdix686NSYGUtVMkmEJBcJQxDFHh
         G+6LaMGUaqbbpnLZk74g+9Cv95PkX5CtJ9xw/UvEMC1It8i2YySQ5+wAeWpgZgfqr6wh
         xcc9uWE4vE92WSrESclHcFOlXGhgUCDaz17+HmMUQz2bcay0eHXNbnE4hLhM1LWLBZLz
         xbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670427; x=1797275227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=kt3y1d18obZLhQYO2irhJw9Q/aVZFkTq/RNtoseZZfdMdXa36VK9CtFf8EMoihM8/Y
         rX/ZOlHOS3ZHyW03CjCl3CXBiw1ObeTxBu2H600m8xu3KXNhW2DMALphDTIbe5nKQU/C
         kHDKP+UNNTigaEIdNxDwN1mHHij8kSZO3jzkJtq/rnECRcPwtO14cxFmsihaEV5WPdZ1
         JJ/pv6Gbkpx1ozKzBATtz/1oXWJljA44EnGrrcXCzPVSb1I3g4xgUcKalZnCyLU3U7Dx
         tjB1ir++bZSajBATzizpAU5hguLiMdQikyXX8DhLQ3zR5SKveT+J2BKaim+LrT2p1Z3n
         Vebg==
X-Forwarded-Encrypted: i=1; AL+hErEQthdzqwymLWZHScpcc+Km2EMP5ZnMRd80m8gLQKuY6/6dB38zME4LFKdpot6ePPynHBYqyfGYcInykQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/oqlW4rofXJjrjEtNcgVnDMaW9TWaTuvovMMPVYIKiE4EeIudZ
	fVx1PlGBeVaIeMfoZWbsbpJfNWs7nCACvVG3kpO4lgDWiAh/9aIRDS8wPRDTsJpQJEDxyBKuLCw
	NT5PHia6uTB9JWW/vcSniv2V6S4EyJRc=
X-Gm-Gg: AZFdTZcL1+hf9drjFuAoTVl0qzuRixCqsq9FtHHHM8QrTtWLt9zLNiUh8sniJc0mD6+
	+pAN5f3fbufO2k84nGQtwA+PpHU8DtUDoAXCZQ7vf47Hnxb0i0MzJsRqIwgKrTRmzlfP+xXR+Gz
	X8oZgJQDIWfYwmlvuHKleW9BeXgc5XyhzfuE49YbPcPL121y60UBZX93tO7V66OCI8KjzzMTTqZ
	NyDzPPH5z+bCXgDRVxDngXAM7PsJp4eH/9iozZzXQcGG97B6dNHkIWvN3J2IEeCunStsoxOina+
	PWw0yajUtvp8DZzmlJ3QYMcX/u80sV2XhyIwruNaSzDD5fy+EeqdEmw2sc2EhJbopSB+dmoNIh4
	WrvhkkiujUp8SBb6jBI7aaQis/3i/D68yNaxEdT1Io+lyq3KR+kZajW7UjypqnK0a6InaqFMo+J
	bCNNsuRxivhdEFILEGKEGpFy/oNmQEcw==
X-Received: by 2002:a05:7300:c011:20b0:386:c4f1:bbdb with SMTP id
 5a478bee46e88-38752130003mr14328413eec.21.1796670426535; Mon, 07 Dec 2026
 11:07:06 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125112613.237333-1-clamor95@gmail.com> <20261125112613.237333-5-clamor95@gmail.com>
 <20261207153749.GA474919-robh@kernel.org>
In-Reply-To: <20261207153749.GA474919-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:06:55 +0200
X-Gm-Features: Aa3M54oERPlvWfBhXkyd4C2PARFnazsA8y3zt0px9z4tsoYCHR5eM3zHizuzPg8
Message-ID: <CAPVz0n3JoBfP-F47TGpXZZBZ6S+sigCdEiNBiM2ybo3iPtkd2A@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] dt-bindings: display: tegra: Document Tegra114 CSI
To: Rob Herring <robh@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:37=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, Nov 25, 2026 at 01:26:10PM +0200, Svyatoslav Ryhel wrote:
> > Add a separate compatible string for the Tegra114 CSI, as it has a
> > different programming model, uses three additional clocks, and does not
> > contain MIPI calibration logic.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../display/tegra/nvidia,tegra20-csi.yaml     | 37 ++++++++++++++++---
> >  1 file changed, 32 insertions(+), 5 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-csi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegr=
a20-csi.yaml
> > index a1aea9590769f..6296f3ab1d0ce 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > @@ -14,6 +14,7 @@ properties:
> >      enum:
> >        - nvidia,tegra20-csi
> >        - nvidia,tegra30-csi
> > +      - nvidia,tegra114-csi
> >
> >    reg:
> >      maxItems: 1
> > @@ -24,12 +25,12 @@ properties:
> >        - description: module clock
> >        - description: PAD A clock
> >        - description: PAD B clock
> > +      - description: A/B lanes clock
> > +      - description: C/D lanes clock
> > +      - description: E lane clock
> >
> >    clock-names:
> > -    items:
> > -      - const: csi
> > -      - const: csia-pad
> > -      - const: csib-pad
> > +    minItems: 3
> >
> >    avdd-dsi-csi-supply:
> >      description: DSI/CSI power supply. Must supply 1.2 V.
> > @@ -121,9 +122,35 @@ allOf:
> >        properties:
> >          clocks:
> >            minItems: 3
> > +          maxItems: 3
> >
> >          clock-names:
> > -          minItems: 3
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            enum:
> > +              - nvidia,tegra114-csi
> > +    then:
> > +      properties:
> > +        "#nvidia,mipi-calibrate-cells": false
> > +
> > +        clocks:
> > +          minItems: 6
> > +
> > +        clock-names:
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +            - const: cilab
> > +            - const: cilcd
> > +            - const: cile
>
> Keep the names defined in the top-level and just limit the number of
> entries in the if/then schemas.
>

I know about this preference and I have tried every possible combo of
limiting items in the condition section, none worked. It seems like
items list has priority over limiting with min/maxItems in condition
section. Maybe you can suggest how to resolve this?

> Rob
