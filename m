Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038948;
	b=i45lBMJkfIcGzplNeElxNo/nol6EBJUvGr+RkGujDrXAQAmq9OybocDAQmAlirde6Iu1
	 h8+6tigKrcz4vIRamq7AL7GCWj/cR2fpFwQIwjNnRmHKFkilJeiKumY/4o71hs9yUGuQp
	 8kwb3bqHNGA/ErZ+j1TSV19rxCVVcdF/3CiUA7v2RkqVLdO5y/sOdquFQ5CVLXdFEBIf7
	 SoOpUOczPU3Tw2OEizCAVFjoriXxYfJHCCVAM+hG3dTQz1cV2smVTixIVXgLkF3HCqNBM
	 +OqVJP0VJkfgstgidLw5NSPonK9+Sp7REOfcLEfFPeTwL58qbxqU9boIupr6VPssaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=GHM1VYnHlCu5mSXPCjXCSWIbO5no62RfDdR3EQrdbWuLxznv0d5fR+UpZGOFOhM3kxQA
	 eDcmEFlKpM5hd1a7kdjKeOgzRGOKVAX9C2598uqxHYCX0zWLk2Ab1ILGpTlrCTDpteHwx
	 eGtraugQtVwyf+0BmzIq3xBmuRDQWncbxBmvJRaS48SmV06UO1CtvJQSqkorqa4lrcvCv
	 Yj1aZMTTckjcx8QQ/t86+thWQJLPnU08kl9Qcb7NkZ/HOogu01js4nKYCDZ3up3wDiYaw
	 L2daUzYS5aDPcuzjI5ZokRyDSZczQ+Vd3Nf4iX5EOWv114jTR1KLzb8Y1EN7hW3TJuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddhkk6Mm;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E27606A684
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E27606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddhkk6Mm
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a192844so1174847566b.1
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 03:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038947; x=1796643747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=ddhkk6Mmem5DGEFEU1TI6AQd+Gj+CbxjiNhToqpqE/CBYw5IvAh/u3F5NrnbD4cIkD
         2fBMJUxqad4VnS/aTXRXpYU5IiZ08p8DJfp0fp3H0eaEQ+l3qzlGmHFNWUxNTTxDkEIf
         RMUW40M/tlzn0AR9C02bK0ImcGihzxcW+RORrP/uaBCDzYP8mlX7L5GTSdovbrAQ3KQC
         eRhO/qvbD3sqyK+CLFAlMCjhBTfSfseLXJKfu97FbDXYa2cIwsnASHY8w42CA/5QBTwb
         OPCfGH0MUAtVzoUgD1doALzpWAgIsIpiqKEAeTL+h4yV9+NaIBWtJooyTGwqDaOM5pEx
         c+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038947; x=1796643747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=YOFYftnv+Xld+9f8aVMVAva/abB9mVB+gmHsCpUym0ogILSKG6LdrGZYqyTf3YGQJA
         Qk+CyrXo+KtHOvhvII4436M1bR21nX3Pnk9hSpjaBm7kJN4ufqT4V6H3iFse/9CjrQfB
         4Zt0zHhdQ+RtiV7R9fbe5cOC8sYjrwkZ6KidQyneE6EfZm/xRGQh7bee9VFQ/4wOBL5a
         rhEVsuT7+e5wQbe7gGCoHEDd3WJfzCKZgjExPLBUMdbMReC2Kd6PqgAwmwcJzzBOqtaZ
         OxjuQ4UJMh+E6ni4oHUedTCVjidyOPFwQBeGSXh45pTM6S3elkNN46RPWS207svqdoZD
         jdaw==
X-Forwarded-Encrypted: i=1; AL+hErEH3PtrdronLaJ+VBdSmmSkKdKsB5kYfUwocvDJV3VWzT6e3Rhi/U3F0r1TM6on/C9xjgJNvbfcqSVwZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+qXobbV+7hc318vxVDaRbapHtmKRd14x9icd826LI0byZy5IZd
	BDTWdoHLQxLdomrqwXKkpDPaEzjJ7T+pTnbiHmDfWkpmZdNfSyYkAkffJmooSg==
X-Gm-Gg: AZFdTZd9cG4UDy6S5vQ9kcvaHbyFef6exbF7/uUqpAQfY55dVW86tkJvN0cqXdpgdUc
	BoKCrVhKMcFzB3tPH2LFKMh6oBS46jJEwZFULtZc9mqLfgvTaTx4b+ttuWdu+PCq2OHEJkX8ExC
	2lzOCz/YvCyoqKm7IB+2vlqb44TC/ey5EoKfzE6SrwUUWUskzdVR3yvqlfWFAzFwV48VY1jpxKf
	upVmjDmpk1ApJuEMxJc7tGvvHom51js+A2CcG0zM2TgJ9cnPcmX1cZfZsDal8hCQ9Pp4pnEnHDg
	h2YZdLUh/oIzpElbkLbD0d2kDXxVA6QfUIQamquCpS1imAaoRoExUVBFBwHKlNiRMxOEwRygZ3h
	wrefqIxMheLTruhoztZM6j+HWkO8wMo+zjgemqb/4lEGXyy5Vvf/0GZqyyhvpCj6jUcaBDMTNFz
	CpkNDuUJ6hRFhe2xxWFztxhinllEK+iS4CL81dhwblGXIBGTtHesXR5PHEVh0BC9oVpTfu2zgzi
	Y4CcrhEZz7t/S3HDp1sxRVfrTBa1hyPgQChkhjQ1ifw7EDo1jaOWlhj7FwmqEzw9tJX36K/5VwJ
	fDaS8dF9eE2oEYr4kChrS+EH6iR1HkaWQAaCoNAv5PtoW7BRvrtbYbBnRtGiieOT6fyFTEN5vpc
	vsmX2MgDWL9Q=
X-Received: by 2002:a17:907:da0c:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c513a803353mr2451759066b.23.1796038946976;
        Mon, 30 Nov 2026 03:42:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:26 -0800 (PST)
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
Subject: [PATCH v9 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Mon, 30 Nov 2026 13:41:48 +0200
Message-ID: <20261130114155.72920-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

