Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436237;
	b=42n4URsVXzad95O4JRM734j02L/TEBVjxK7bTvphtEkSTI53IZl9L/PkvTKUeT1hC+rh
	 gshp2XXFUeOsPrPch2H9AOg1BZOhnp17kuCISbFDe20iL2vOZmTnrtNQ6tM/s8lWlpSXV
	 UCO1y2YuK6mLd26my0YHCsX0jmMD1ncfowee8c3E3Nqtbhu0uhwXFHhLXIGngeFVe97zb
	 QT2iYlCvfnyP+UACqJkBqE0JqQquoLq9lzqufje0eVavGGaMgCyxkz9saJS7ILJAoxBF2
	 osbuZ3UCO8+ZI8Ki0WwpVs344Godk5y/Fwg8Bs3gq8JZj6REWSoWLcOnMlOl/TdfXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
	b=GrVTMnSDaLHz8PfqWhjmyvPb/ThW34lnG43EJKWycqN6ygtK8zyOu2YmdxcgcQb6m4nX
	 7H8aWeoyENM8e3X9R8ARga/4mQn/rUyfp8ubL+4+C61GlpeagVQBYI+A5sYmS2k9k5vNU
	 sqCi+xFZfk9HvLColxITrQXiHB/rbspBReN0hsGpIeMqYElGOCOpxmLaMeuhiaoYumeVh
	 2afv9tGrHUoms8v25oagfNIWVzTN3ePNNmi2r3oOtUpMF9JLfI2rIxKgmD3lGtGHS5EbY
	 mkTIto5k5R8N4xyGCwILnQMAV4J8ZlbBkL5LF63JOMM0fNU1o97Yq0SWjTJiOd1AVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWecPuVI;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E27606A6A3
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E27606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWecPuVI
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso20814981fa.0
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436235; x=1798041035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
        b=rWecPuVIf6q2KR02rMU7eWBVyOWtQy7dVUMBz7IE/i6RwAUaW1fpJw94Wx3kcC/P7w
         2d2imdvrFxrvyYGp39Wj7Q8Evc3cV23aQ7zAiM0+rSKwcdH7iR+e6SoZsUs4hM4Fkp8j
         Ui3xTeg/6xnYzUqRdkho0sUZ3zGSsU6DtL0L2Yj6odVxk7zTEULKP6XELU3gD9l/KjuE
         gDSV9XF6AtBoLgMgCV4uzhErP3Eja9gMGxwHdHcu+EA885vZayRhIt/U+D+UlmdBKJmX
         esqyC6C6lGBNIA0xhdwu1lhcQyavyY/jkGNVy3nUTqnjqZ0ShpQ675niBLCBfoVTIJEM
         ZO8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436235; x=1798041035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
        b=irhgTSU3pmCMqBZF6NZ20cbuPDSzgTDaMkADOPePoPeBP3JvrjiqAOmfKe5mMDDlBI
         CSX/Vqb7inTdns02bQT3HxLVt41YTaXl/UDJpOvewbNPtEsxCu1vXbXiyx8BDCYQLcEa
         z0svwVgjQEoLn+LPiChRGO0kaRuNzU1ebVl1/LFgbvGKSmd0z43gOtj7UUYOkV0d53rF
         F4CtwVFFpPeFcXIiYmlQ6tguV0y8egUrJuAJPJQYr2vHbMhGiTCv4gNq8VFbuL3GLCKK
         kGyUFPaQUnSUP1Dr9qRPzYMT6PwZkyoOZeVKEQ/O2UysWh7jVWGdT1w0F4tAjFoRnxzD
         7Ynw==
X-Forwarded-Encrypted: i=1; AL+hErHAmRM812AMWCB+c0omyrZOm7nGGvY4uay+VUUVAhtIbsBYVcuPm/SjM78st53GWA4H+6OPIvdxDvzG4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlTo58pAcVYXzL7r2cIxv7jabGwQM453Mr1JgKlH2G6dWFz9Zh
	CDDeaOkEF/IouWmqi9hupPuUWHxZZy4dW3nSslWDchzwtdJVcfZ+PoWs
X-Gm-Gg: AZFdTZdCRV2xcWxhQmC5lyJuSE4urj2hv1vG077zFvMFlTtRbgWWevzt1C2VWImy3sb
	ZRDWplq+LcyEFa5fFKSwwZL1EKY/OXz7RoI36fSCN/iW+jnwAkyXqTINdmy5BBnLlxQp+TSA1sP
	Rm/2bk09HqpljVgdFGAHcQvUVGDfkm3fV9yQoAN+7hHz2wvgZevdOCakK26B1y4hyvN53AYZtvC
	kcV/JNrHYVttdjJrF2WOW9hEVNm0OU+nM6hzs8Xfvzz73IBB+bFVXYWAj859JBMVIlyPjAeJpBM
	8LjdHbXC1cB8/L2zbHDQ7HZ6NwlXUE3yjhQUgFaelbJyQWjv4JtpDPDF8RNsr9wFfZ+HxSs1JIy
	AMiOZuURmO5pXMb3JZu4PHbalHiMPPPEsOCcqS1T+2xSG3g2iv7LynDDc05spJggEOAOSMvx0dM
	W9Wm58azlY6qeyyBtxH0OtBeRPcve9MmovIDLuZpEpeRYTIiWhKpGWKvUXBOvB3O/boedezR5uk
	kPKbTazu+6BQeaTr9KDVuanBF975vyvu7Nn3LBiA6l6xnwvGq2NCvaWEQrkmp+6GwHFyuKpvmYB
	uEj5kp4ISB0s5pt+6XN9V1RnEl6dWMJhYfxPWB2QzwD/HqwqR0lmh+m6bE6ICNSJp7qGIXmPJJT
	tnm1Fhyzz5ZHyL49cyziIUHtJEGkxiBZeetOyhvP6Om1pVMXgJaf/
X-Received: by 2002:a05:6512:3b24:b0:5c5:5377:d98b with SMTP id 2adb3069b0e04-5c55377db63mr475864e87.21.1797436235248;
        Wed, 16 Dec 2026 07:50:35 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:34 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 08/13] dt-bindings: display: tegra: Document Tegra20 RGB port
Date: Wed, 16 Dec 2026 17:49:51 +0200
Message-ID: <20261216154956.405944-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the single port used for the RGB output link. This property is
already used in device trees, but was not documented.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index a42bf7ed37a28..77ed36ae881f8 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -98,6 +98,20 @@ properties:
         $ref: /schemas/types.yaml#/definitions/phandle
         description: phandle of a display panel
 
+      port:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: video port for RGB output
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
+
 allOf:
   - if:
       properties:
-- 
2.53.0

