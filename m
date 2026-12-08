Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738014;
	b=TTEehYdxBnyQl4gvpzt5MizU7nNL8uH7X3+lFrY5h+6LBfYDRP2y14FWmmYl5XcJBfLW
	 Cq6IqJRjvgR35YsYJ8Xe70p1PSrMnpUxI2ziHLbYun47Nsjtt6yl3MIQQ5CSIi5n4ITNe
	 iDeBfrB4OOY4VVr89Ty9fizYbqxeS+KSzeTGIH5oRy8xj1QZQJv8EEjWprs6q4255xVFz
	 knFcKAnckPdopjeNX6dnjqGR9a3aGebRmjI/xECWGqOv6ieqRcBKbwmKQgLRiTQKMzNvZ
	 d/LS2qG7BTgovf0VSylYNhLJnxH0/LRc6QbvqYgORaRsCIwQEj/m3L9QGK6igPMkt9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738014;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=03Rt7xnznO6FdkdO6+Pe0RVoKE+f+zdEIz4+hmW3ido=;
	b=X5VwUVtqMlLre1/Om+Bl7qLBz8ypKCObWbxguNqrMMAcwZZITHDWGwdgYjwnT0340Y04
	 lWtDfRlaK7ZcIr9oueVNEg2XWm365rgGE6TmRWTW1WMDH4CDhdMrIazWkoQ0gT8HxAPq3
	 5nK9WmG/ge3/4R7M/FHubkHUHX34+PhJiE6bXJQJsehT3DY4Ytzas4JJhqDkjclzkXPvz
	 0x+qUla7d5yWEs7hvAzNel4BigeXU81L239jq9WBhZMK9xL73Aze3voug5Y5j8WNpCjMY
	 LcKD2vogDSpWMMVD/k3bwSB0JmmMqSxO/46vd410LqT2i3Y3b+dlYLtf1xWukSWr2OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EgKrX8Wj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.7
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013007.outbound.protection.outlook.com [40.93.196.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C03606A334;
	Tue,  8 Dec 2026 13:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C03606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EgKrX8Wj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ycYNWBi2KVLty9XsiccbyIFM1rqFnG7BuptlIN9xE9nhGSZVssfavJ7/mRsjPg234oLw7SfDHjypmfN+/w61ORteg78Pt5fvoiOLb9VTf2+Ifk7EAV2hR59KVEEu+hrL5k0IBXHGgPV88mj0RPouxWogu+R8SOk5LQPXt7vPy5/PI+3btNJSLtIMVuKpQ9JztGTgAI4xZ9OXyyu8DJgPFY73wgHrQksk/aYRE92LJGP9k+Q66Q+mtYuBAlCVwwwqjYxk1H1qRxd/zNYlyiomMPOeD5K5dHwWs/232PRjw1fXoZ7pOaHH8JwAHdnt2FlCwQGuAq232o21wMI6vxqzxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=03Rt7xnznO6FdkdO6+Pe0RVoKE+f+zdEIz4+hmW3ido=;
 b=q5Zz09PlkPjHbMIGAhl7FT5ILcGBhah5+0dykkSd4xrEVOmwq3nIJDeHUnsWgRAPxdSWjjeCMypltTnAdl+J4+qkMZQagsAQuS1qt7wB8FQGcvY1xw+xjdyRLRZD5KDesyJpkIuEOJ7PKT+wG+HM8LfWpDagwlzXeB9zQAJtXHTjdqIbSspOudS6j8OvwhrzsmEmv/E9+nmMCjMf0Jf5uRp6k32FgE9+Cg5n3XjwdDTlAHPFi/7FZQaJ9ylnbgBwE4VhTz44qqJE7FGe32Rtz1/+QFctuK9OxNTxuSqe5IuTQ25liUpt+EAYmNhUW/r27Xi5yczkscmfp0Bf3jy1uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=03Rt7xnznO6FdkdO6+Pe0RVoKE+f+zdEIz4+hmW3ido=;
 b=EgKrX8WjJKptk4/af5lG3LeUIhwBhA+X3rM4oIPSfTWu1f2KmlH9VEZoEYr1QOXJowIjRy/WoPNIAd8gZcvSan7sMIIn7eIRKaW5ItUWLT9g/mgU++Ws+PcfTnA5Wixokvb2fumww1pJoszJV0H+NjiD5RsoedM3XB84tEMCcze8sgqCYdr8XF1ljPeJQ1Od8tMhVzz2LcUMs8C8gSDjRqNP2gpBQJFZJ4hYXZPFdcLL6/0MnXsV86Tri1ZuZCIKmeiN+NtPwLmmA9d+grJ5wrFKuxAYJh354ZvXCq+6gh8HdO0/98pmfvvFVHdbHkdQhoXzMQAcLRi0gYGiy4Bb0g==
Received: from MW4PR03CA0040.namprd03.prod.outlook.com (2603:10b6:303:8e::15)
 by DS5PPF7856D51FE.namprd12.prod.outlook.com (2603:10b6:f:fc00::654) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:53:28 +0000
Received: from SJ5PEPF000001D3.namprd05.prod.outlook.com
 (2603:10b6:303:8e:cafe::9d) by MW4PR03CA0040.outlook.office365.com
 (2603:10b6:303:8e::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:53:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ5PEPF000001D3.mail.protection.outlook.com (10.167.242.55) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:28 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:05 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:02 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:37 +0000
Subject: [PATCH v3 02/11] dt-bindings: usb: Add Tegra238 XUSB host
 controller support
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-tegra-usb-v3-2-64bea49895d1@nvidia.com>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
In-Reply-To: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, "Nagarjuna
 Kristam" <nkristam@nvidia.com>, JC Kuo <jckuo@nvidia.com>, Mathias Nyman
	<mathias.nyman@intel.com>
CC: Thierry Reding <thierry.reding@gmail.com>, <linux-usb@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-tegra@vger.kernel.org>, Thierry Reding
	<treding@nvidia.com>, Wayne Chang <waynec@nvidia.com>, Jon Hunter
	<jonathanh@nvidia.com>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D3:EE_|DS5PPF7856D51FE:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b6aa157-337c-467d-644d-08df5532a31a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|36860700016|376014|23010399003|82310400026|10067099003|260925022911599003|261022105027099003|260925021311599003|56012099006|260925021911599003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	prnjAUeXVyUOp9SAiB9i9BbVsIbDSpcNlue/T25OXXchSF5/XyMh9iTjK98DmpfeO9l0bWcx+Y6ofCVXSFuJF7ehcolcMmrQX2lVwfq2LzDqs/SQaNsPgP0UzmCAy/zI174qqy6N5n3XeBu+8o/kbyJdwGzlyr7pRUMzjtp4VNbtwh4GScljD0kRCvb6qmEALP0ArcLi1K7e886EINjqt+Gx/xJYIFmzlyTMZEggLhw14zpVEcQz9QBRecH7jeE3+j46URbERuCnZkVDWFVgb/C3J1rgCulBT6CbOi+6F6BwKK8zBW3SkmGgIMI7/ROo12NIzaadqC7W2JP8PRXpvMiplUL1a7gZLtKgFLKfaka9RMzx96Ezx1wks72NtppZaMEN6Bnr7JU0pJePKVKeZRT6AAQxMR1WPTaGdLK6ujtLA/KOChFp4oAocXOZIZOwyv+GEU4YLJ90xvADZdep/NurNidlPZ1gOlOrqpzHpGqHCIOplbKn09ZJ9k8+1p2mQ4SmsE3rWvS5civOaNTRhi/R+w6NR48cAi4Fy/9Csh6pG5gX6QPoy4ceMnC2DMo0U1VRibmUNVDJ7t0gNmbljicG7EYJmDKC4sVa8H2bSBjQMFZ9TgKs6duX/fuHdlz6dfI0+yuxyDOWcYg1xmz7mQ5tFyQzEbllaPhGW8jLQwdUT7PHuhbgU1pR5/b7+y2y4OmVxPmfYcaB29k2khqAwA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(10067099003)(260925022911599003)(261022105027099003)(260925021311599003)(56012099006)(260925021911599003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9eVJxBtNbIBEB0zb5QPkCqaBhAo4yb+UDvt8gAoPbiUI2sQrpnaHzGw/YgUcj0s3rZPiMwwrHVrDK7EarEw34UK51Pi7TfkDKSQvSUTdcHQAgEVjgqzpiwGVTwMs6iK1YUCPpNKnqhzAo8nJ+DeIaHga+dnKQ8vBjnK/tUpAO6JAGvQz94yr6eWpDDL/yRDpX4gbvuVxGwLTuBw2XVPV5U+UwqU8yhBP4WGOj7cfx9sQ+sh30rG5bA2T8B6a99NZVZrohuLlgbLB0nk3bSuyJm+C+NOE87UqkzYLHPhRYAflfaia0hst4c8EAVP6h2WcGUY0/6zk2jeNziA2DdgdUA6/cGFT/RLsMxjDHGZYedhq6heNJM0JLB8kb5ZLMV+dvsL6sbO8bUeM58CrNjafgBNw/la0k3a2Z/AVRCzSf4cTPGr6HjHVRbnecDK33bva
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:28.2735
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b6aa157-337c-467d-644d-08df5532a31a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF7856D51FE

Add a compatible string for the Tegra238 XUSB host controller. The
Tegra238 XUSB host controller is similar to that found on the Tegra234
device but only supports up to 3 USB2 and 3 USB3 PHYs compared to the 4
USB2 and 4 USB3 PHYs on the Tegra234. Hence, the binding is also updated
to limit the number of PHYs and interrupts that can be specified for the
Tegra238 device. Note that for Tegra238 there are 8 interrupts supported
in total; 2 for the host controller and then 1 for each PHY.

Unlike the other supported SoCs, Tegra238 controls the XHCI resets
directly instead of using power domains. Describe and require the host
and SuperSpeed resets for Tegra238, and keep power domains required for
the other SoCs.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 .../bindings/usb/nvidia,tegra234-xusb.yaml         | 48 +++++++++++++++++++++-
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml b/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
index 4e4d7fc352f151bff29d5ae0718b749961260ec0..e07937f8700003668c38f0dafcd0db786a754481 100644
--- a/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
+++ b/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
@@ -19,6 +19,7 @@ properties:
   compatible:
     enum:
       - nvidia,tegra234-xusb
+      - nvidia,tegra238-xusb
       - nvidia,tegra264-xusb
 
   reg:
@@ -140,6 +141,16 @@ properties:
         - usb3-2
         - usb3-3
 
+  resets:
+    items:
+      - description: XUSB host controller reset
+      - description: XUSB SuperSpeed reset
+
+  reset-names:
+    items:
+      - const: host
+      - const: ss
+
   power-domains:
     items:
       - description: XUSBC power domain (for Host and USB 2.0)
@@ -162,11 +173,44 @@ required:
   - nvidia,xusb-padctl
   - phys
   - phy-names
-  - power-domains
-  - power-domain-names
 
 allOf:
   - $ref: usb-xhci.yaml
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: nvidia,tegra238-xusb
+    then:
+      properties:
+        interrupts:
+          maxItems: 8
+        iommus:
+          maxItems: 1
+        power-domains: false
+        power-domain-names: false
+        phys:
+          maxItems: 6
+        phy-names:
+          maxItems: 6
+          items:
+            enum:
+              - usb2-0
+              - usb2-1
+              - usb2-2
+              - usb3-0
+              - usb3-1
+              - usb3-2
+      required:
+        - resets
+        - reset-names
+    else:
+      properties:
+        resets: false
+        reset-names: false
+      required:
+        - power-domains
+        - power-domain-names
 
   - if:
       properties:

-- 
2.43.0

