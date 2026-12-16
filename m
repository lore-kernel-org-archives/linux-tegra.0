Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436234;
	b=bYffjcimTiRFHTeN3JjMYNfnKSQstVImPByGmsK70HfQUaY/Wcq+mUckwrcDTjcm0vLv
	 TsMD41L7UtcKnKAZhENuF52tV3nBFob6f2GuKaDPjZGo4iG5JtYmR3brgvEdHmhv6c4gf
	 FOVmKRpFQteo23AU6QFPKghKmxCtmqEkHCwMAFTyL0sXrMI25+P18BQMNrJT1CoODqm4D
	 sec1TNGEdMU+4dM37r59HFJ1tXhgofM1yGWNUVoSj3MJqgpnPZUBJiG+jyb2PwY6CsKsy
	 xgO00y92xEMVx5Id6+tfqW5+6g3Bsm3jLgwJVeNIFa4KmSWB031E200kIV2u+S2kIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=2K5K5CHRKixS105tjN3niiK8/Cng8kIP3ZjeGevZ7Oil1ORzCyJ24tjd+VMQY4acxOUM
	 d71ObejUUhUfNG2KTp84cUsZ5hRvehzEPTruEnnsBJa843TFEi/jZQ13NpNd52XXdx/xZ
	 F939cYIBPUoLqIHYKA4sP05xakbFbEZ22Os0yDZ6glJIkKjKSEqifBFDWKfwZX9u5LW6G
	 oMaB5sZDPizoVHsKE3HLD3OtPM5XNa2QhKKqt/JnRWPJdPWcLnxR6FU3g12YgLZQtA6Gz
	 4fk08r9SLgYBP0TjeNWMzXGWX/KckUjM+Zd3J25gWypztpic0+B9eTb9+dZJKfvPHNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tr7112zU;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95137606A339
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95137606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tr7112zU
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso1356612e87.1
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436233; x=1798041033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=tr7112zUsk82Yusck9iUqASOkavkXbtUjJFKWcPDaUF+JUQdumUKocXfZ2V2a/QEOR
         88UzWS6Imn5EFP++/D5mYBCANyHwo5AFlcij8a8c0CRt/ylR/e03L27n5pZe6dGw2grw
         mNJImlVl4kLLk4aH2HyXUNvkTg2LON4ie0UwzFTQYg1GQ96Cvi4cceuIYHcKw6e5IWfh
         0CHXq8gF7fO7LBWrcmd5VPjRuaWISbwdWMNmaoa1aZlCqBceVqr/NLzToc5159ymcjYh
         +dxqcdoJMF+uQ6BjSRLjqVITcCj+frl9N/l7Nm4MNyJnL+kaXHlEopt/zVyQp9hol47U
         Jx6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436233; x=1798041033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=vVjBHddAn/RrgwNpTyXJv15q2bIwkeALpZoMLmihFtR7hA1pG8TYVeGHPSzjBy6aWC
         5hkOk4nbMjDkYmj3KThD2l0FBwxZpq3WAmklVuSAfgAT+RWaIzUlKOXB8zJ9PGDtHAEk
         z60XCLZtiFzBSwqjNep/OLPSgJdVPhUJFph4AajX7QxgkQ5btqrsEESQlyICv2OwI1i8
         JHhFQizgPyN/xD7frY5edteri4xyZZR4+zs5soOcVxPbaNQ1fbspw7oDx9OicWtP8liD
         ifTGQ98AIcX7WHqhIeasvG6/FcBWmwAJcHTDQv1S+oe/iciJHuaxnvv+XMJjYB6mcMet
         B2ug==
X-Forwarded-Encrypted: i=1; AL+hErG4B4OM892Ctzz+L2iTtqYkdYJ9jInRjw/6Qaa6kE32exJ3JCQSl0diYqkVzO+EIEYq2xtN928LuG60+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1WhI1AcsauubYN66l/9owz83x1UMoZBhHyr30UqNRgzeDhpjF
	yMd67BKtouoS2IqabrR4EF7l9uI8WBX9bHbdIfFG/Ow2CPQYtZxdU94j
X-Gm-Gg: AZFdTZcKEQLpbNSSH6vnYW9W+aD/1dKBRBUEcTqt2FMp8NL3S+degPLMkU6au9WwiFv
	SJYgaY5u1dVepenGe/2G80tvwBJzaHu9Jvz7aCqv8M7UdAwp4oD2SUUKbwWPqEYPfYCnrGFurYV
	M7SnOjgmSJaG1rEJqCoLYUNr9lKNGkpJt34vH/MKRSWgipkibVEt3dHXH6P4omJdxRWrO+Wt/9v
	GoJNVabXYxUGPxbuJuexHqto0QGvXsss5ino1+LhaI7Ehz9DkBmNE/Rt0rDoNEx5O7Dx9LZc8vz
	eGM6LhTGJ7X4knlRU9jxylWaFwWm8MhJqntcyPDCRlAuuj5Xznj8ly39ToujTgRex1BIav0b7vC
	jjRFRe0zCyz9Pra70rqlN3U7uiysOMHPpZt3ln6YQjMLfkRS/XkTsKKX+H873NeK2P/7n9eg681
	XhZS+J+fYemMYktqz45km6W5/vCp8wgbjA7SRQlIgSpnGAuYNwy4iC3t/9qucnJYYGdlz6R1Vzj
	Qx0sPcHS2U4T4+xxBKvWSLihqQVDdwRxh7Oh/3fa/YJaHGfiL2HFZMSn73pjMDrXIIRza9Xpnzp
	CnHwOIZjcybQnIjUmUAY5HSFPj1iESPxrgiDLhzhK6XGVmQhvleJdofOjmWY+2BaB3YrSkE31um
	nzMb/mgvVTsjbi3rwycPnKgpEbzUf70c=
X-Received: by 2002:ac2:4f09:0:b0:5c1:513b:5729 with SMTP id 2adb3069b0e04-5c54dd38c97mr810413e87.51.1797436232566;
        Wed, 16 Dec 2026 07:50:32 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:31 -0800 (PST)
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
Subject: [PATCH v11 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Wed, 16 Dec 2026 17:49:50 +0200
Message-ID: <20261216154956.405944-8-clamor95@gmail.com>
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

