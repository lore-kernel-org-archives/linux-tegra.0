Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738022;
	b=eWNbi5I7Mj76OLqCAmBee1mJorXNUZ10ON8LygtakNko2RB/p5tCbz3nXaQDAAHIJBV4
	 qKPONCaSVp/K18p0UN9YVFVPrmKjehFRaeA7HujhRSvr5KH6Ek+mvvW3SwM2bFNUyGCpB
	 EALRVGcL+BN69buY/TzwzVruWiCtaBjp/HCHHiOm2QzeypOwTwtIA5nRV1qu8UhsohCne
	 ULUO9/+uRlqC8X/fGLK13h4yOBJKuWK0ikDdnmdcAq1H1POrmNwpXE3rs4ghGThtOfO/J
	 r7d2CuCz+k3DO/E0nEUA++pAz91dYRJ77lIu05tFeMjIRkYFk7Qs00Pq9Qpr2Gh1dvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738022;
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
	bh=9K+/xn1e+GI6ob96bGHOMkxutlQFu44C2deI2czjnBo=;
	b=M4wqGMR+lH511rh3bQIK90tOE2RbeE+GTF9eKNa9ThQsih3QfrW+8suf/9M4rPrty2qt
	 3rDa0XauYHm7HXw/T1+Dic2+6zvCa8KaYG7jwomFjoo6YhmnDgJtFEbd6Bagq1Ja8TZYf
	 kBu90Lsw0EtEpveGa+VWpKwvXJ5+fDN4+Kzs0mONicSxEPdcnvBlJei9ivF1as9zW+Jhl
	 Nch9H++lyr/IENDeqflJvFVAcZ7m8BT2p3xthgRZwuc5guQ80knytTwdyHBEF4ek242U8
	 qPOe0AaXCczTYSyDy0bjLXM6qu0jnCiwuUz5bSiVlIQFG++pVSuk2oa+qP0J6SIjhBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZsD8XBzx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.68
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012068.outbound.protection.outlook.com [52.101.48.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AE5606A32D;
	Tue,  8 Dec 2026 13:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1AE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZsD8XBzx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ilLUBESUFglmcRGGgZrwmS9QmkdR3hD4UJp72WZoMQl1WfzILSkUolJzivlBB/1n+ED5XS0kQqfMBGRXQTYeAthShllQ1p0rHKyd+iIshy34fGRDd7vCIPZP/6QtTxLajjH1BQ3gQtWM8ZWuVblqp9bgNV93FWlXc1Vpi4Ih7djiyUZFBodMu0fDS/35t6PmAsEcT7t7FNOwdb7EzwihcSl/auG4FPLrVC3A9n6qSGRmbfGCzJqf7pk+MTrT2SuaX8wuh4ONAGM5Vt/ystgzUa7zCqI1VeMTsRYgG5V2bAnJGwQQAdrPoaqKc48vwfgwKdulipmWxqiKlyFVnx+kFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9K+/xn1e+GI6ob96bGHOMkxutlQFu44C2deI2czjnBo=;
 b=vSr42B6GTnjQZFgFhJp6CxLy7gbdZAOvJ1lIa3JBKdSmTJP0OSh+0Xc49pUsnZLHACratMAZprGEMcOKC0Hrai/OdOvxJzohuR9dFemDNun/oLR4u2MvaNcNFoLLtwJWdSoxXzuICbuv5bHTe/HvE1+yXlYfPuHoU/1vsyxIN4EaEiOt1Q37q+rPggDNFWX+jbRrup+rxQZAOBmfSDPKfSrDysDHYozVnuSZW39TKf/bmXcYX7mLgSdkzyirF+OpYmVtbEGuLjXL/Lawain/P3b7eZFXJQm2T8OChgusZi+ikk+SulWmk8rH0D43udMesHQYCVtltGLNL7ZlD2GnxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9K+/xn1e+GI6ob96bGHOMkxutlQFu44C2deI2czjnBo=;
 b=ZsD8XBzxEm4n1sGltAmmnRZtO8rrMjLki+ZaambKWvVPDkyiou+iy+EfLloJnH66sSa7pL5vwA7vxsppa1Zvf/WqKIK4QOlYNZsOk5A2k79xS6IGMr1x0sSTeYuM3KH1cnSh3FWhqs2+Tp/Tey1GimB0StMNuLyyOjnEB0k8usqMm5pV0iJvENEa49NUmtteWKBZeeHAzjFIqhs1dbDxholKqelGzi5atPVxTxR2vzUmlsd0llXRrrDcUCcELx3FctK4zW2ZJRPb/xrSGzZQ6AAYI9GV6iIvOhZ0G4D/FLHj+dKtjcWlYVkawttSKOoYjWZ0pCSYkwPVQ1CotmnjWA==
Received: from SJ0PR03CA0152.namprd03.prod.outlook.com (2603:10b6:a03:338::7)
 by SN7PR12MB7834.namprd12.prod.outlook.com (2603:10b6:806:34d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:53:32 +0000
Received: from SJ1PEPF00002320.namprd03.prod.outlook.com
 (2603:10b6:a03:338:cafe::18) by SJ0PR03CA0152.outlook.office365.com
 (2603:10b6:a03:338::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.569.11 via Frontend Transport; Tue, 8
 Dec 2026 13:53:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002320.mail.protection.outlook.com (10.167.242.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:31 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:08 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:05 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:38 +0000
Subject: [PATCH v3 03/11] dt-bindings: usb: tegra-xudc: Add Tegra238 XUDC
 support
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
Message-ID: <20261208-tegra-usb-v3-3-64bea49895d1@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002320:EE_|SN7PR12MB7834:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ef3f3ad-8ebb-4066-b256-08df5532a4be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	kvGuJKIkMhqSkb6h/FIbfsgRijYD3L7hI+xTJfHwOqSU+KB7+qkCDb+0f6Rqmq1dTTzMlAhSGrhmtNRRne+E2W+mt+ItsDUYm7O7A82OltHSj+oYy2O8AH16GbaJvl2WhQ24GdWko4a5jSkzJ8LRUGRZq8jiTXCjyXWcspY0xXvuvpoabRusV35uSUNVmcoMmHnigJK5dF3L/AWfTsTl5ub5bVs1CNp4vteSQ9kH4rtWIkYEX5T1L5xRMKFCkGDPiUuwBdDxG6KU2s6cHgNk5klaWSZMRUuNXWjLMwxRIwHkd6TN6O5NINth3CpZEfrD3JZ1YkFJi+l3CRadmboW3easdCqWlkl9lAaMqfkRd65cWXehXZN66nWR/KX+MbWKbSgITRbaim+CK9nioFchCS4MFQebd6pGAww67C8Z1SR2SKrGz0DJM6DYnyOl/4VT7UJw0ijZc8o6NAz0RjIlAZnNRAJ7Sa79ksHyA7ePVrVZ3B+k6+3yFQ0rmxgMVEgwlxnnCqQduq+0W7KXfPQGJT0pO4b87el7OUn21Qad3h+i0LuvK+OxLP4JxsRmqnjwSHQPaTpIAhF5sYYrxcUpvQfjDyaEqJXZR8/AS9GjCGwXYZf+g7f2nO50WAHFWX7rczwDV4dwWFJ8sRcbTorGXDJIUcXEB7ObGXrYbRyhT8A3IAS/8fhmymqcGSSUC6ruFFaPdDUDAbtr8nes30hP7Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OLkqwcMvThV3FhzcfUldmd5BiAUX1iy9QdaTGhx2zLFfTzwS0DVt9F2RX4BLPESwk43b2jwi79yMhvf2qmddYBpJHpcFHfGLgwXJPK6CcAmSkiufOw3pfR2BeZFMIE+j/dlfzC68ECQMMCL5QX5xBePmMkrlDYLxl9Mburqapj8JqMdlv4O3DokzsQYl8yucPGCRRNbA6HiT0CYxyFUCEGCpliB348khTYdoDyFDFICe/pGJsHqJGzIc41YoeXsLVUQH/QYYEG1sQb8bB22W30X/J1N5HSwgDyx9iy8vY/j/BkNUq9uEhtELf/5Yof/R9LVjjTtNfwmIPdw+dpxfv4GgnqdrylXbxwUSlNffMVMzC0K7FAjWZAhXABeRgpSV9VK4UKwPlRfuDL/Vaz9KmSbztrjWxXO98ba6gR9VJ5Si6a90Cot7eAkucYiKi5TT
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:31.0318
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ef3f3ad-8ebb-4066-b256-08df5532a4be
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002320.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7834

Add a compatible string for the Tegra238 XUDC device. The Tegra238 XUDC
is similar to that found on the Tegra234 device but only supports 3 USB2
and 3 USB3 PHYs compared to the 4 USB2 and 4 USB3 PHYs on the Tegra234.
The XUDC binding only defines which of the available PHYs is used by the
XUDC controller and the Tegra XUSB pad controller binding [0] defines
the PHYs that are available.

Unlike the other supported SoCs, Tegra238 controls the XUDC resets
directly instead of using power domains. Describe and require the
device and SuperSpeed resets for Tegra238, and keep power domains
required for the other SoCs.

[0] Documentation/devicetree/bindings/phy/nvidia,tegra194-xusb-padctl.yaml

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/usb/nvidia,tegra-xudc.yaml | 35 ++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml b/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
index c6e661e8915ca4d3e905331299d981f4d3964314..49b3d311c2d3cf10bf8d0a5d08e2b3dfd5d48b5b 100644
--- a/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
+++ b/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
@@ -23,6 +23,7 @@ properties:
           - nvidia,tegra186-xudc # For Tegra186
           - nvidia,tegra194-xudc # For Tegra194
           - nvidia,tegra234-xudc # For Tegra234
+          - nvidia,tegra238-xudc # For Tegra238
 
   reg:
     minItems: 2
@@ -73,6 +74,16 @@ properties:
   iommus:
     maxItems: 1
 
+  resets:
+    items:
+      - description: XUSB device controller reset
+      - description: XUSB SuperSpeed reset
+
+  reset-names:
+    items:
+      - const: dev
+      - const: ss
+
   power-domains:
     items:
       - description: XUSBB(device) power-domain
@@ -117,13 +128,31 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - power-domains
-  - power-domain-names
   - nvidia,xusb-padctl
   - phys
   - phy-names
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: nvidia,tegra238-xudc
+    then:
+      properties:
+        power-domains: false
+        power-domain-names: false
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
+
   - if:
       properties:
         compatible:
@@ -152,6 +181,7 @@ allOf:
               - nvidia,tegra186-xudc
               - nvidia,tegra194-xudc
               - nvidia,tegra234-xudc
+              - nvidia,tegra238-xudc
     then:
       properties:
         reg:
@@ -170,6 +200,7 @@ allOf:
             enum:
               - nvidia,tegra194-xudc
               - nvidia,tegra234-xudc
+              - nvidia,tegra238-xudc
     then:
       required:
         - dma-coherent

-- 
2.43.0

