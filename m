Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738026;
	b=OARJBcimiL3lVBGYNlp+tPqCCpq5mrTGy6QTtj+aWSjv8g1BBZUlYPjSld3Nw+01or/h
	 eW1GwDUIXi2v6X5mZUP24r/BHIZKbW26ucrV34FIG4/QRlw/7+WQ1dKoE10nNaRJnXgIN
	 kJ6Qtn7X9a+MS8Xgq7OdQPu57rUuP5HyyecfdK6iesHZWlm2AmZVOUuj3raFLr55KIasc
	 wxX5ALSgEB7s2tnTPNwGkVyesEOMcGlNbJLY5ZTMgAfzAIB+qlp/MaY/ZLqabrPu4KZYq
	 j86hyRwKXkgOdVRdv9s3jtaiB28INNSkHNeSbolslpBm/YGlC8OzOus/tS8bvmOL3HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738026;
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
	bh=+tXQ8k++VhbiiOhp0SgMMUMzA7mdCiJGyjpdUFavSZ0=;
	b=VjyEPSsXDGAnlS+2tY7S+tQIWOdJ+45AtDvSRZErh4u1Giz+u2EHAvhksRUElZaoNVqY
	 am6HV2hAKpijtgFIQf4aBGT7VqA8sMsMW21Ka9pCTDZYz/sTZ0pH//lBknoSI4oE6Ggdr
	 N7UibbH8gYJBHfztTQIFMX6rQWc5rSQNpJsEoxR/eBXwNLokmKsB7fDUbtfvaHSUcl49l
	 UOkXxydtASo5Sv8UWEuCAM8KKEf5Fpl00Z0+m78gxiPACPehWn/Eb2UWp3Pvi2UDq1xB6
	 w7Tn0VJzBazXBCRqvr9jNkA7fz//QdqwBzPey86G54p90MggOza4QqPFMMhp5aopoJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R4LtnHzn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.29
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012029.outbound.protection.outlook.com [40.107.209.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EED1606A33F;
	Tue,  8 Dec 2026 13:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EED1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R4LtnHzn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i5IOEdVJDf3dn2ArSeQX8ai0p8AAxDWvC5kA8GMZR/OYi0acx+9ROVnbekW1UlqiUolervOxrTqD5xY/iVzcPEjkCtfKX1iwNI/xW7Mmtz3SW4Ye8QbJs3y1lPyQw5eqPKr1jBWsm6vU2KtonVK4jTz0NQpZkKHZFZUQPHqz1ldGdrVOu8e84KzWMZ/MxeJdPpX7eMP85XlFK1S/ipqiTqFWY7PHY+qvhmJthxI0SrIFcKKbD77q2Rpmtn+5We0Qtp3orzyc1imDFd5mTxqFZ3vH/oI4EFWbI34jqzbboilEjkXXqFOdlKomGpkK4/Zr8XIQZhtpVfBotD/nv1749Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+tXQ8k++VhbiiOhp0SgMMUMzA7mdCiJGyjpdUFavSZ0=;
 b=wqtk1FndBYjF10fOPrvFvXkwuwri5m1+goh7Wz4ty7LGhWCex+Gk6wU+Dd2iocT+RhBpDiofU/8ZK2a1TslGjnFIoOIsgZxbTc0yonZhKJe/5q2sQpLCyOZlT5E5QBb+QdAIN0YIAW1AoY+DH2unlGQECyS/oAUKRW3VIL/ut8wIgiffoFdaUqwqDn8Xo79fWjfltT6XJVRr4+HjnxmdOPCTZMWVZOUIDOBLINyVeCEEPpFFEMONuEMC8hsyt02IKkRiD6a3qnyXdAmNSt604Qn11kKIT8g7GqZ7pNKH0i2NA9pSHZ6atHDvI/1yUJ4dKphDdAapPYgIbzJCu9QF0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+tXQ8k++VhbiiOhp0SgMMUMzA7mdCiJGyjpdUFavSZ0=;
 b=R4LtnHznbhc2aGcWPKkaOmMt6abNFpyC/dwRpG9Xq7z7KoxTaktFJTWcC7ext/kBy/aJbY4aZnBXdDqyRZ4fmhacpq1fcwLzDjtb/u1/X74pFwScRm5u7q6o9fULbKJQbBKbcU26JhepNkF49gknn/JrvKpceDc5IetjqCVL+earvpF+Zy0Q629xqkaVp8mHxczp8LJDEEl5qB/bDm9CnTAaaaihrbQKzeCKtc4EfH6JraPuvjb8Yx2Hg7gmPgnsymcolhIjkmWK3yhYKFRRPKSvIv1pE50VNdZrqrG5ejhmCMGsFuhcrDUvTgVLnL+j375R9LF3TDwrCeiKk/teFg==
Received: from SJ0PR03CA0222.namprd03.prod.outlook.com (2603:10b6:a03:39f::17)
 by MN2PR12MB4110.namprd12.prod.outlook.com (2603:10b6:208:1dd::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 13:53:41 +0000
Received: from SJ1PEPF00002327.namprd03.prod.outlook.com
 (2603:10b6:a03:39f:cafe::1c) by SJ0PR03CA0222.outlook.office365.com
 (2603:10b6:a03:39f::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:53:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002327.mail.protection.outlook.com (10.167.242.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:19 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:15 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:41 +0000
Subject: [PATCH v3 06/11] usb: gadget: tegra-xudc: Fix CNT65 configuration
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
Message-ID: <20261208-tegra-usb-v3-6-64bea49895d1@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002327:EE_|MN2PR12MB4110:EE_
X-MS-Office365-Filtering-Correlation-Id: 5de141b3-b8b6-48ce-2fcc-08df5532aa69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	THZ/0yDVrsJeduuFeVZSiM3rRD+cP/uVKYK+88FydadvFsgpFBp54t84NcK/zTS7OxOcON6GWDk614B4jIK3RCiKFMwtxb4o5Fr1mpNy/nd97FRX7VnoR+Dxy9UuKJSPJnHgIR65cks0lL9GOZlQAdLbfSG+TvVJn7CCteCh0BGTO16GOOKX33DRRtys3e8hNebyt+D0Xw5Ok7FGpkTP10o0ntfoPpYNgaE6/D4764c4hXpxLBS1lIVGc1qzDnrnJsbPIODRsImx162nI10wXJZk3+u3jSH56wQDOhIhjIrR+yPqJMbPK79lmxFwCGaMfbHySgYDMu6ossyC49gPGeC2OOvZwiZFVvT3BC3UrbdN9oqMowZeu0wt8vQISDbTgNYw+C5WhtVtLbv6OGWEav3pvtX/XP/qOai89wEc4Nn9K8EhNR1BY16lsKulOEikar3FTDpiTU1HDt+41mcUfo40ezSu4MkF9uUi1iEFk65MXFqAgC/U0kqt2xFmhKbblN3Kt4omznm1cN/qyY1LqOkpvSMw4WLXE33bb6P6BbSIOk9X/9TGGxjMGsYPIXIWElWIKJKAMYpWMlWg0JTFeA+31iZzZnJcYcfWbpIq9OP/WffyqMO3jwJ8l+nLD5bNCDVO+VmRcs2CR4P/rSfK/rdGQp93qtrxejgBnuVXrLZ6cusIpNhbYNi6D4z7a7QWH3E9Zb6Lw8y2uyJHN1JvKA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1GsBbCJLitaf5zG0bFR9OLHjntRZnVR+v/i4h2g/rL7vNutmSuI5xlQB7DhKrVIk6TUnqfCzFjenUEw811dHX9m5ZV0iSp3rIqdMHSi9q3CP9ErdWcOcJzrKcLfJbri8N+byop/aBeyu5OMfW491131ZvZQ4DAWqLVtFj/FGeBkUnvDGV1aBFPQe3BH3/Zhu6RSvLDpN7yyLorHYLJ8g9d4Lt5h/YLmgoSSGlnwUftjnhlhS5WtwuKTGjpZyccJ1IB6plNcvM3IJIwsHEl2BDSB+JirTovXyBcwd9qgG61cmjW4VNvoGkfNdiYEHt5hFqZ8SW9vVSVtVZeyCf7Kmcq/p7RZ/KOSqxBtqsNeOpEXxo5qIdi1axH0R2ZzFHtibnZeZU9SBv+fWCSHThkeOzji1tkKwETcMoTcrarr+WLDWOPW9da6ccVzoN7yE8ec3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:40.5259
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5de141b3-b8b6-48ce-2fcc-08df5532aa69
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002327.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4110

Both tegra_xudc_limit_port_speed() and tegra_xudc_restore_port_speed()
prepare a value for SSPX_CORE_CNT65 but write it to SSPX_CORE_CNT66.
This leaves CNT65 unchanged and overwrites the preserved bits of CNT66
with those read from CNT65.

Write the prepared value to CNT65 in both paths so the Gen1 and Gen2
timing values are programmed correctly and CNT66 retains its own
preserved bits.

Fixes: 88607a821ffc ("usb: gadget: tegra-xudc: add port_speed_quirk")
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/gadget/udc/tegra-xudc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index 06906558dc41759e1d649dd642468594272fb003..02ecd5f1b577d2a0f07f3653e58f875640f40057 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -642,7 +642,7 @@ static void tegra_xudc_limit_port_speed(struct tegra_xudc *xudc)
 	val = xudc_readl(xudc, SSPX_CORE_CNT65);
 	val &= ~(SSPX_CORE_CNT65_TX_SCD_END_TRPT_MID_MASK);
 	val |= SSPX_CORE_CNT65_TX_SCD_END_TRPT_MID(0x4B0);
-	xudc_writel(xudc, val, SSPX_CORE_CNT66);
+	xudc_writel(xudc, val, SSPX_CORE_CNT65);
 
 	val = xudc_readl(xudc, SSPX_CORE_CNT66);
 	val &= ~(SSPX_CORE_CNT66_TX_SCD_BIT0_TRPT_MID_MASK);
@@ -678,7 +678,7 @@ static void tegra_xudc_restore_port_speed(struct tegra_xudc *xudc)
 	val = xudc_readl(xudc, SSPX_CORE_CNT65);
 	val &= ~(SSPX_CORE_CNT65_TX_SCD_END_TRPT_MID_MASK);
 	val |= SSPX_CORE_CNT65_TX_SCD_END_TRPT_MID(0xE10);
-	xudc_writel(xudc, val, SSPX_CORE_CNT66);
+	xudc_writel(xudc, val, SSPX_CORE_CNT65);
 
 	val = xudc_readl(xudc, SSPX_CORE_CNT66);
 	val &= ~(SSPX_CORE_CNT66_TX_SCD_BIT0_TRPT_MID_MASK);

-- 
2.43.0

