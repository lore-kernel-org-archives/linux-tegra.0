Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038956;
	b=cYHGRIfPq1C/55MUiwo6SpdyYaT56q7yKGdBHZko86KlShjqgMms0hy918OgF6YHNPVy
	 NKeYYtVpl2vSMQL+p5hweEar3m+6knsg2XgXMkyabOQJeD2rATtEw65U2xfV7slfnCpEu
	 bMBEhCcyPWy+JZ5U14YoZY/mhcIQJRO1FhyO/OOqdhyYfRf9FDhqn39JvvOp7hPY0+Hm8
	 Yt9TgYiyQj/00CfaHde2MKp+8yTz5ssXEii/eJS2IgXWwuvYh+00kEhIRvPhjzS35acrL
	 4JK0NnKi22dQtjfZbgCMW6QHcZtxtIS5b2BufMMUTWO7B8xDGViXtQhj34SYtWivGDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bRo3R6N+XPwcrdhVm4yNd9pMWfTBGudfta/PwUymqE0=;
	b=YlJjkoBYLqaOCBeFi4ZQfyXhWCZo/eCvOTHwznQ+qrjCkZoNWTn8rebZ5B7SElMPtQRY
	 rriac9oifOIoZXcC5YO/5F/OQJJAaWuP7d3gu6qfkmz641latZy5N+d5Afn+QGHSyvEid
	 /62huIwDNXoCvhRJzWJkGbI7vhWNAoBNnph4oD8hDqdsbCZjaYFKw2fz2RgXn9ag6zIgP
	 8hBtIC6Z9qQyWyhCwWW3YBsKLewAsI9jr+A+o/oWPY2wY+J4zrO+/9/DuVCKE2q7GufDq
	 Y3QrG/Z3lEtleQ+Gtx/kILLIJpm8RmkBQEg67bnCn25cigviILC+r0N/mOrv0aOCqrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6tl7PJL;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB2160A262B
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB2160A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6tl7PJL
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4322d310e7so775868066b.0
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 03:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038954; x=1796643754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRo3R6N+XPwcrdhVm4yNd9pMWfTBGudfta/PwUymqE0=;
        b=i6tl7PJLgnUO7FxU5iFhqjj0hBvjqFpByE/GsQOHqRQ7vwuR2GWPo/EquboQZIcOvh
         MaHvMk+J84e1XaY6ByisN0RI+aEXZ12oETxslkFJDoabH5qBk484h1TlKEqZ/FXnTtKq
         g2MI8vqOx11Sy1cZh0J/yMeFmsrc8hrTkKaBIOqL9/lPRTWwrVix6D+cwQ7l0XUX4HZj
         yVaTLQSIl024kjtfCurVtZaIjE6ZAnroPFozQ3nFzVCeZcOi9pUK5ITjvEKNH2npWYps
         ABYf2X+ohoLjmhneHFQJlIe8wHy1HMtLz02iVMP9qcI1pcBvZGHljZNYNO1PQ9QGPlim
         rirg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038954; x=1796643754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRo3R6N+XPwcrdhVm4yNd9pMWfTBGudfta/PwUymqE0=;
        b=CWSb+fZw5OD6uLx97jZCX6veVMXdCg0bo7Cnr8xiK9KiJxwj0Lfdn+Snb+XavXGYOZ
         D2YGXsKjPV7d+ZluY5bwEQOt0V0TPj4Tkoz1dWbUkKmUTJLkhcC0/JDeB+nufxrYFBL3
         KLGUp7fGCJcRR61IP9dxeEp+/1S2Ep+A2n55cYc7eEIlAW4S/CqDg7wARgxvb66C9wMf
         N5SIGrBMRUzG9f9Q7VjQCIAkf47Ozf6fdwQ8U9RW9qo/7zSBWQBKhe2HW3/a84pXu0yh
         FJZRh8kYKEgpFdqYFBeqgwSRPjmh1SmN98CqJZiz3U/TqtUYoYTVHmtY1gYtfoJfJ0C2
         Uoqg==
X-Forwarded-Encrypted: i=1; AL+hErFgiH9vU0dVtTy56KAHWP/FFhRfuJ3Hxs00AaNJyMyCwW+aKhr0IKe/qIYzDUw4pH08zImkQJXZ8zzDRA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8MWQmhzr793szofLCf3leZjxqsP7W0YWBuu7Wg8uxcRgoruktK
	d0DVujAPTAa9jtdn7ttqjQLto5o/fNV2WmhXZLw7kFyVMrQ8u1QqGz6z
X-Gm-Gg: AZFdTZce6f+zNbFFeBF8YWzZKkwlm1/7eAlquUyKMIdjbYRHNGkYlSMA8zqitINxZYL
	MpVwdHlfkik2q1dAhsGfpaIy2T8Ci1iv010QkYKeOIfj8tPuELZ9fVzfcYWt4azG1V+hzab1kFh
	8bL1C3vARAsT71hWzFiTE+LoO0jx0wjw0Q/pmcbG1PK1WEjRpdg0BdJerCP+Vnn/jHBucNqE/7s
	0YwfY+2xSW4NaetKZI6OYQZJrIsOhl+woV5EXOaORFM2iUkitK+NyPD+W8ujYzWUEoaqS8xzIqu
	MHFvaCL5xm0+RcDWgHzlk5QteU9WWTQwmzlK1fl4IH7KO/6W6+nEm9l6tAyEq6ylsMDGxW6+vlI
	PrNAVWbzhq6RAQMYDTcxoIpNODEWvwBQc2Et7MxcaQk8Aj5OXztEF9PikbM2uY8XK0wVfNQWvhO
	l+yAh1Dodq/lkLIiXvRwbEahVzx5YnId3CWF/1NCtgQB8TwwrWISGTzQNLN5UHtprSB824FvFN9
	OjOJP2tRc+G2guCNKHU9AU+ZJVh/0ViGZvAUn8fP/8gBp9VmzAaqMJjAazzyB9cpq7CGMW6BnvM
	7HPbqorsrWWe2nIyVDkRlJlD4nSHADvb8VgLgLvJF8l4bw1UnVX08lzjw0RG5IziEFPaUQ+A5Q0
	Vw1M/uFJP0w==
X-Received: by 2002:a17:906:f5a5:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c513ac7e167mr3054354266b.39.1796038954101;
        Mon, 30 Nov 2026 03:42:34 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:33 -0800 (PST)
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
Subject: [PATCH v9 12/13] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Mon, 30 Nov 2026 13:41:53 +0200
Message-ID: <20261130114155.72920-13-clamor95@gmail.com>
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
index 4d14fae3d606a..bd38e539ecffe 100644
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
 
@@ -167,6 +170,18 @@ allOf:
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

