Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611161;
	b=maATW+JpmU+Bvp1xhSZaGFnLWlgXPYl+ws/1tygP3ez0i5zabq5rLEhNc+QrBsKo3Uhq
	 3bLw8YOc8VBEgFVBH++SSnGWgrgUke1DtTDsbR+SOMrO3dR+vWnGyo/LZSzXB2OqIUses
	 AqGOPI9zH/84UGosnF13IAdswTkhZmEMN0FDWYNW2QpD2lAU00ZcqsCzOL5b0fV18OZdT
	 Povm5ktLaGNvVoJOEKIcauZ1EKURlNIWSYvIJGwIrgF/m1M3V9m3VhgeITy76FOkF8GlM
	 OOWMaNLapf7Z+kle8F9BJ3DbGsGneLPnx5CEaaofN5KzJm7x8VaP1QnZKsDYjDLhgqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
	b=T6rrbachRKAv5TGA7dcrRfgRdyQK1NotyvVmUA1k2WYd1SXYkcvnb2Ho05S+IKV3WkkG
	 FJA2z1aFNxc5QMpt5swyYq9Vap7g2RaCBnaIm7Eo/5yMMbHtcpxSs+Af5r4p5x53smK8V
	 GStWRA6vgkvsxQCyZaEw33kpGp4DPPl5QjlGV2dabQPNu56+5kdsK/qg3R2xO30FAMzrq
	 hg35KXUDZv95r4Y50aD7SiOKnmyRv9rG4aw59Xj7ngeVvqZXOu0JK/EV2w88v0/2+k7vW
	 jvJaknW3oS6rh4JamchkXvfpLJVfl84r93lZ+YQDuygd4crIu0edzgWP+EjEbnEK9Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2xp52p8;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C2B606A6A4
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C2B606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2xp52p8
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so21832191fa.0
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611156; x=1798215956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
        b=u2xp52p8eaoInUt6JkchxU8B6QbUiu+T6eHX3cXYSu7U9depPxE2uF6mJ718gIwF+z
         PnawB4XBxf/9sToFgZGTnFEWf2Ymkw365VaO4AAVN2ek8FdwznXm2UBnEUhn7W4cF5oU
         +P8ENw/RGDMr2EnFvZyoLG4URt5xWZin4tP/FbhBXDZMo0w8ziMvKZWpkiMdi25EB+8L
         MChMym/PJZxQWlqRe4jEp8yxlM2Bq/R8Q2r7op2I/PxZcS9k34Aph1BicFO2xZL0dwWX
         OYWOP0uf5q7vOJ4xaksMmTyHbw2qaZvH5rN17wrDtx6+7/kSDVWTRucN/W9z0DgVEzcX
         +/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611156; x=1798215956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
        b=PHFGW1t7G4iGc5wj6X1B2ar2GTtTw1HUVkdUBhrU/2mAQjK+nCRDXo+HPbfGuqR6co
         aoaf03e23vj5iU4VT1tdv68voXzkYroPMfeeqrrZR8k1wG77ZMEe1KVPidVwEB40+5po
         ToJAs/fZi7XlHtCVpyCER0byPioUZc18NaZiSFCbA9rSq1DkY85rhmd63YxDGfajhWvP
         Yk+hyQhFdBkxitu70qC87B+ngp5zaOC3ZPttXujfYUi2aEGlKSqYcOLtjdycfZ5ud8nV
         o4OJeIXrUEV4h0MWWLliSoGf5V+wUQp0tZd56UUk/jnTxJ2jmY3WxwxuG9HC62s4To6B
         DcTA==
X-Forwarded-Encrypted: i=1; AL+hErHHn/5l2U09sZDYHo56KL4ELhWo/1CiqvulLrU6UADUMIJfEAnF8KVVFa+rPsus8m0nS+/EXFnIxjI9wg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLlHcyZU1CTTeKiW7PqsQgQnnuOLi68SgyX0URxklugC2F/5h6
	3f0uPHBzz5zyZ2n5oSySr/efBmN9Z0wCOFN6j/aE65KBGbq8X/JwTEFZSTSgbg==
X-Gm-Gg: AZFdTZd4ao4KRy4Boqoddj+r6hwNGmyidyj5B3mTeqQcThPz1Cgst022LgMR6k03Oa2
	bKJUrhhdfLFvSrsNnF2hQcxGEkB5Rte0LYSMjKBx+315xn+dDHffVhh64vTXyZ3xiFxBDS58gJc
	M0itDt2ZrCeV4boCKKGBQ7l1YeIip0Bu1OrlBjoEynUdmoWdGUgX1rmHQCL+jR38mDvl1vDsGHD
	2y6yjlJrL7I97MgMN9PQLoxU8OcRXf8SsV9e3tUjlqUmh+iDimlGRD3JU0hservgkIPLaVrvIfd
	aN40erwEj4hLYmODzZXi8ce7a5EDrXzo40Q052lMBw6jJ4+An+BMo0P1YrCCHRQjrmYrCHzOry/
	t5te4T4U6e0QintCRNDMG8dDOYeUmyysjSqn10ThkMqieNFcLeBeUVSjyB7ue67B7h5oVhS040P
	SOTUuHi38YVW0wD1mX5ncVv6/yD033Ey3htU3EE6MW/uMJrzQgqPR+PRpA74sFS89/L7sMQQeBe
	XIyCcvcSvsCz924zXR1K0lqqkC6vxheyvQ3rR5z35Mv4ekoO41zajQfFnq+m0Cqt5Qp73EDjAMu
	EKHfRG7ZSa7YRGi9P745B+rMVMlHtyT0TKukcwAkx2kK0B/C3iGm5GAZWLi83xZoptjIY30xlWH
	bck+TdBtBZgSncpTMzOzDkZqOlwsflJ0mCCQuU2NhtC9cnCYxoZix
X-Received: by 2002:a05:651c:a392:10b0:3ad:6e95:50d6 with SMTP id 38308e7fff4ca-3bba60e4e1emr9555051fa.15.1797611156141;
        Fri, 18 Dec 2026 08:25:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:54 -0800 (PST)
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
Subject: [PATCH v12 08/13] dt-bindings: display: tegra: Document Tegra20 RGB port
Date: Fri, 18 Dec 2026 18:25:02 +0200
Message-ID: <20261218162507.144870-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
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

