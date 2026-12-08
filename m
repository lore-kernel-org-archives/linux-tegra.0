Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733729;
	b=bM4/qOt5ROMZDqxtuWYZt9+FfxqhKrOKCRfsUTpGG9qHJb3kb52Qd8T7myYwSF1rT69i
	 mtzVhIMR0CJvaDKLULuSCpBwKZgLx/dYtBj8a4ECl/2bdXQxDfIukfoa3C7pcFpMGD0xx
	 3gw5EtHUptAQ9DJnOqJo7r8858YeRz77nX6Uy7ou1tjxcoghre+mhI513SgV7RFCmXwKn
	 cownVG52ZQWmfNKbD2D3nu+NHM/tDWT0JcVEgu4r1NK0eVzWq3wTQKGAuffSskC9mI3jl
	 yUjjInfgx+cqC3r0uNnzuPs6+oJ/GJtQF6oinDB5d5uSJ5ylmuJH4qR6FnE/iD5tzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
	b=C2MHrYfevXxLkWQFUnc3T2ebrvS43vCO/EC+3viYn1lNtEJk7Qv2nRVuXwQSiGUpQ2GB
	 bB9B4nDXgOSW2HZfeB3+L/ZAB9gRtcsYJjquv2hLSI2n0+MmrQWDX+B3UASiaiksbKubP
	 quYkis02zbXi6MiyfRBohc2C3RlzLUjlkAdoQddSwkEMjy9kVcPYNqLzYoc6z4Z/0WeA5
	 B7rCo+HnxBkpfKKxk6TO+Dr5ccJG+tpG7PN1vbfPk6K2b2M91ZLcfQ8lZ4vkCfoof/Voa
	 rvQiswY8akz/78qxXCIkTHU4MXu6T7+3xMspz1MaSG5m9+2hIw++KpePfYldhwZWWTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltoKRnry;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902D060A2605
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 12:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902D060A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltoKRnry
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so635424166b.2
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 04:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733727; x=1797338527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
        b=ltoKRnryFy8JqH8y6ZNCx6KVZmAxtZzjmKndykiPSzRusmVC7jDI6mytst44rvIlfH
         woAaUbCayX24x/0rcTisYifWqTJOhK9Loony1tAtWzi3hCe3uvcCH5PMQ0YPClCNPV7z
         awHjxHD8QbbX+f/Ap/QrF6blhBHTTE7bCi7p9TGBeWSf0222nM2SUE81tBSHHhi10gwz
         CbCWNS1cNGV0H9F/D/h9w0gEFYkm374YISsMO0DGfRDBkhiZnJGFE4ZaDEpsrHNDGKzE
         IFtI3Lul1Y5lyhUNXC/oUi8ADHXnZ0hL3xqzaUYgE49kLLVzQew/pQ2Fhkcon5W6yWeB
         QuPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733727; x=1797338527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
        b=mwMUn5/rHjhg3g+1+LWbIz1y/srjVMGthCqhcOxPsKi3bzelKX4jXfzxriQK9+1Vl9
         DFcYsjUX8+aA3opO9C33LYG5CqFKbu0DxtGRAZa7WYHIMVmYil7jmnTJA6+SkWUbbfDA
         hpN2HXrgge5tRd07XVYO3hUPhqbRBPNaPATybhsS0aSkKUm/ENjZGDAqvLvOqUBLSpID
         HNgBjCsfIe5iPtiFIBEYbNQKEkHdGFFta40oL914rSDiYd2pJiQOt81pqzzUsJuerXry
         GIo5c44zmQMAqduXK+KhvEEs4dGvlzBq66UNZHJOuIvJUpzw/a2z4xja5Fk+v+6C7kx0
         XTkw==
X-Forwarded-Encrypted: i=1; AL+hErGhSP+jtJdCXH9zZboFgMMlXYHP+hLGMIRGIyIgp5FowffL3rb1ln8SvVfn9S8kOaxG6JpFumR5BgaNfA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9yRj08vmM3Huu3vqns56VeXMVgDRY5g/Zc8RzKsZyZGeKxInZf
	YpyL5AXxRc3cXfmD9WID3rsmqHoow6ezoG6BN8MKDHiEFHPjskJQ/NXe
X-Gm-Gg: AZFdTZfbuvQzhpYvX4OqhDzHjIk963j9rabfkz5G0hwBAKWOoyBzzLCn0PQZdjNSxUM
	YL0KMN9niKhr87PzD7htdjLioBEPVpsQf4cfeQBZvfBmXTRseOUB8WSAvdAdsjP1AX7EVXp2L9a
	A3ML8KqNOy2+23uJUhhwOYFaxYsoDUTKIhC9EyPVk9uNMmNw4w28bwK3dxv178xqiTJH7fpx5j4
	weDGqbMdywtZKcAFC9IpGjjfgTSArolgtoEW1fsDl1Pkn/g+nYRq648gRCzhnSBI1aANRjan7va
	g07Oe7ckVJHP+V2Ybb9lHoXRl5HIPKjsjgcvpwoI3iXG7GhyYCoHnEe6rsWuKG+rfLqscplW0sf
	4G12ocKEVt9Z+OHpUYygEo5Wo9dhSA6GHcC0QbK2/9HfwdK8CWFBJS6tr03YrTeIQTDf+q1UWNj
	dC1hSjrrLP7kDSbOcgTWS7NzmwK9458+/ieK+jLF/R5mNo6bTTN1N8LFdGihmqQD34CaoWgI0uO
	pI+xX0qC5qgQ53zQbuTVc9BGQbty08VtmI9Cfm3m3LxJFBnBnqF3qpiIt1UvnD2uRGHhUvOWBi+
	02a2lJR110XUBd6aQPiJLkOimUvg+PUhPy2Q/75KGqa8mVqVUJtNHlPJ88lf+pxNzFGo6b0fAG7
	LzWwj45Ab9w==
X-Received: by 2002:a17:906:8305:b0:c52:75bb:c86e with SMTP id a640c23a62f3a-c5275bbd3e9mr547675566b.26.1796733726941;
        Tue, 08 Dec 2026 04:42:06 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:42:06 -0800 (PST)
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
Subject: [PATCH v10 11/12] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Tue,  8 Dec 2026 14:41:40 +0200
Message-ID: <20261208124141.181932-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

Document 8-bit CPU parallel MIPI DBI Type B interface provided by
Tegra20/30 SoCs display controller.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 108 ++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  15 +++
 2 files changed, 123 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..6a34202f80765
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,108 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nvidia Tegra Display Controller based MIPI DBI Type B interface
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+description: The display controller in Tegra20/30 SoCs features an
+  8-bit SPI interface that closely resembles the MIPI DBI Type B
+  protocol and is referred to as '8-bit CPU'. Each display controller
+  provides two such interfaces, which can be used to send MIPI DCS
+  commands to initialize and control the panel while image data is
+  transmitted via 16/18/24-line RGB.
+
+properties:
+  nvidia,interface:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Number of DBI interface used, 0 - primary, 1 - secondary. If
+      property is not set, primary will be used.
+    enum: [ 0, 1 ]
+
+  panel:
+    type: object
+    description: Node of supported panel driven by the bridge.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: Video port for RGB input.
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
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for DBI output (panel or connector).
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - panel
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dbi {
+        nvidia,interface = <0>;
+
+        panel {
+            compatible = "hit,tx10d07vm0baa";
+
+            reset-gpios = <&gpio 175 GPIO_ACTIVE_LOW>;
+
+            avci-supply = <&vcc_2v8_lcd>;
+            iovcc-supply = <&iovcc_1v8_lcd>;
+
+            backlight = <&backlight>;
+
+            port {
+                panel_input: endpoint {
+                    remote-endpoint = <&bridge_output>;
+                };
+            };
+        };
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                bridge_input: endpoint {
+                    remote-endpoint = <&dpi_output>;
+                    bus-width = <24>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                bridge_output: endpoint {
+                    remote-endpoint = <&panel_input>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 69be95afd5627..a014bf0dd508d 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     type: object
 
@@ -155,6 +158,18 @@ allOf:
             - const: wind
             - const: wint
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nvidia,tegra114-dc
+              - nvidia,tegra124-dc
+              - nvidia,tegra210-dc
+    then:
+      properties:
+        dbi: false
+
 additionalProperties: false
 
 required:
-- 
2.53.0

