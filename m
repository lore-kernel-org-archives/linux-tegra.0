Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588693;
	b=YYZvX2SQTy7GPiSgg8MSiXCAqXs2AWyzXwt3mkCyyDHxwfhUDkH1dHpIxFhcNQl76YnZ
	 zwJIX5sxmDSLfXDDcl6xzRdH2FFw6jADRMxWZE84o+Ni4MKpxkgKj8asug9cA1dv+5yuz
	 pquCoGSHOD3WLuj91KhzNngXPwvNSbjx/x/BhjlXB1dQIn8Q+/ldlM1536wJf8R4W8ht9
	 sbqUTquv/zNHG/v0g4n54UEOmAqwswgDDZcdcl5kz3rIV/iWw+EVulRRh2Na50fWAqJO8
	 ivZ8AZ9gKNa4giTZ8reNEhLDG4ATzX7TO5jD1HQkVMlNlpbqrtFHvkOkdPM7bRfupZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588693;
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
	bh=rwljuCOBDrGupQgjk8XHgwNzU9xAvwYdqJRSZtUaLxw=;
	b=uT7XWlpjptWdXSTEY7e6tzX34RzidnUYnbAOfj1JooxIF3vro1Rb+eMDXszsQ7tAXpAy
	 5ErAGZ4mcScJ6KXRd9rqUF5D6Envf3e7qIsEWzBwx4BeazAaDOQ/fulI7EzGN4oMYyVWP
	 dhRlV5zoee5oAXW4+fQkjYGkTL6lw54gPga/EUBmoG6jXO4UT7CCgIOchBHzLYW679j29
	 oBaUtk/SoeHS55vefrebCqLQUj++E2i93AFEQYd2v7ozicUpDt+x1nSqG/os0Zd8kdQxj
	 KH5LTIv3NWMI866SZA7kWADg4B6Z1mGs06WjxHdc+3eD5R9xpW5xW+9I2srC1Lsg3UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cTRghRPY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012068.outbound.protection.outlook.com [40.93.195.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780F5606A699;
	Fri, 18 Dec 2026 10:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780F5606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cTRghRPY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tu25qwzO//+2RIwGbWdWvNKJ871hopTMK5dmxxCdpVrSgD8CIdnT2nk6z1qduNZaIVJ+sr5AqREZLgykOEChCeNOxmCWuzmxsczsPN0aBCrXntlt3cOUN6YMhteRsvXzRjFxRbH9o6uAVZ7rKHD1vWnhUTnyNdkDLg93xZxuPfaqzLhrrKOQ/hgHXF4Dz2ubv4VQwD3G5kG2Y/y/5lQfX2Dgk2TxKQnmeOh+Bw9sioW4Z/QGz6yeYA/ajxx560bupBHsRAQjbgtmAOSmPnP5WVvtBtJJJTjyI1KLudJ7WHQBoNEe/2r3ZMQ+WDYouXOelNJ0G/gPi8CCbT1CECYGow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rwljuCOBDrGupQgjk8XHgwNzU9xAvwYdqJRSZtUaLxw=;
 b=QOy28KT/E78LXpYIASfjYZJd/gRBazBFgpyYYfSNHNdfeV2BtEpRi29cugpfuvWkCO1GPFw+tHVD7o+MYVUXjYtkGXqQstMI3vDRxAEjuphzZnNoD9mHF1kT7prRdBhfkGa8fhaCnUTO3q4GdzpfxpDTe+C2Q/yFSE9TDGRMTdF5XmIl9VFcNDq6zqY5K+O8pjksWncWAIbHPphy9/fjcZB247CQXSHpxkPxHljWUJRVgLsVca3ofyx63LzXa26+n/ECdAMiEzNj89fP++wSlnHkead/uQgaTdJEUoCfb66iA+MrIXj2RQIj/pvY1h7n0NPDkQ5bfsGLUxOW5ZqHIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rwljuCOBDrGupQgjk8XHgwNzU9xAvwYdqJRSZtUaLxw=;
 b=cTRghRPYCcM2fgvZTaZzwOGjwxeHflOo8MVtn3NLReQNH988vPtwBcbHzI7jlPRVr1DP8oPZZsaEvJDYoUcg2OPlp09VUCozJ8i2hkNhO8lmaNIyt3b8UOZtRSJnIHmk8fY2v9DYYj3+ci6vOhreHsIAC3WTH0VtJwTS2wBVC9KW4WANJsilSxJj/9GdZV/w0Legub5XKpf05X3dltMRjCCb4WSODlVtx0UMkKCIs1UbMcljQe+bejFwkvEIPNwvg4Nmt38x0thiMK2g3zYXZuJRwWe/2wnvSWUhINk1JujNXy7QipypD2tI7PXz1LjtuuTKfl2XMcZBoT3wBG6wCQ==
Received: from BL1PR13CA0331.namprd13.prod.outlook.com (2603:10b6:208:2c6::6)
 by SJ2PR12MB8941.namprd12.prod.outlook.com (2603:10b6:a03:542::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:11:28 +0000
Received: from IA0PEPF0000003F.namprd04.prod.outlook.com
 (2603:10b6:208:2c6:cafe::f) by BL1PR13CA0331.outlook.office365.com
 (2603:10b6:208:2c6::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 10:11:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF0000003F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 10:11:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 02:11:13 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 02:11:11 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Fri, 18 Dec 2026 10:10:58 +0000
Subject: [PATCH v2 1/3] usb: gadget: tegra-xudc: Check current device-mode
 on suspend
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
Message-ID: <20261218-tegra-usb-v2-1-2621f0151d5d@nvidia.com>
References: <20261218-tegra-usb-v2-0-2621f0151d5d@nvidia.com>
In-Reply-To: <20261218-tegra-usb-v2-0-2621f0151d5d@nvidia.com>
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Thierry Reding <thierry.reding@kernel.org>,
	Felipe Balbi <felipe.balbi@linux.intel.com>, Nagarjuna Kristam
	<nkristam@nvidia.com>
CC: Thierry Reding <treding@nvidia.com>, <linux-usb@vger.kernel.org>,
	<linux-tegra@vger.kernel.org>, Jon Hunter <jonathanh@nvidia.com>
X-Mailer: b4 0.16.1-dev
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003F:EE_|SJ2PR12MB8941:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a9ca1e1-cf94-49e4-af5e-08df5cef47c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|56012099006|18002099003|22082099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	afQsSjTc/UbpLEG83zszdb7V+69AVkK7skY1NipRUbSsX5QHu/FYr5XfvxGqpUlcxMt6XwSh41yxc/oTG4JpAMVgytTkUzkH3aASZu87HqKTNINvd/NWbaH0OrrXnVPmIQoeOCSGZuZI6O/KsAolVVBmYutd+1Y3lFW1xRbY4DJMhFDg9Ufrymg1eR+AeCCjI9nUyrZdoj87phYx9XCXuRMRKbFYMpJdincM3vyJiDEUabhVS7vXinQ6KuvRJC5Zemzncaa3ditF+AuT4XTSh8pDXrqI8WIxQnqPhjlkBSzjR6gQgDfdN1bkIdptvgDUb9iEuINVRMqIf6LWb2X43GxydIolMUPt42bszWSLPTw7PLHkR7JyZB5NXn7l+f2HWrwN3QGGNPnnvyrL+eXrc8OweiPjZOBGugcJK6SVDCqt8wDRbokYbrFFdqJ/bprlPLmbJj6q+T0jaEKlpbqzziSjbEa+zcZxby9qimN1mUcQTv9O+hO4ojy3GgQAQeVUp7io9cgn4QBRrI160EsM4+IJYY11olCSxUQAsQCj4TX+SaNrVDqpkei9rpnMo7xPlapGvBsiwDnQ4lFfgdZ+OrompMJaGSK1zTyQNfsA9MQqEW0YwgVy3/g7K1UvopZnJ/EfNSetOwZa7rcKtQqpVXRTEazOYtO/WAvAI96pgNfZjv/g3tCNuEqfBoBj24odo/5QFmIHDRhWz4Enmh+/gg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Y6dSXSwXWTvcaXwT30mHlG8rymfEWgxLuteEqJwCPJ+Bii63pmNu8pqllgdUvZPcAdPTxaDHZK1HmkrTtIxS0YVnEqETuWSxWat3jMbgTt8nXYcZLmqyvi6vnK5x+8nwEv72xihQhZLa8zKYDN4NHCoMJrz4DeWSnAPn/l1SZfvtG9HdBydVb8dASxCg7kTI1b7xptU3u2LcLRnyVvkTyNhNcf+z2tF73Br861c+G1at8Y3TvvS9Q9KYFW49jsrH/SS5hoJvUC6FkibsiRDSDLpznl3xTr4yxGzDgnp877FUNlgKP2FQuMibqtOfLZpAeAsD20RhP6Acrr7Wz6mhElx8tEmHvwmrxy5luYQqxivHPR7MgvEBMI+uqBDqc92CMaccgiQRVc851f5eoAjdUIizbhSdczKluxuskycczLXB08/RkvBFNG/HuZI0D7sk
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:11:27.9475
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a9ca1e1-cf94-49e4-af5e-08df5cef47c8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF0000003F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8941

A role change can race with system suspend:

1. The PM core takes a prepare reference while XUDC is runtime-active
   and device mode holds its own runtime PM reference.
2. Before the system suspend callback runs, the role worker exits
   device mode and drops its reference with pm_runtime_put(). XUDC
   stays runtime-active because the prepare reference is still held.
3. The suspend callback flushes the worker and sees that XUDC is still
   runtime-active. It calls tegra_xudc_device_mode_off() again, dropping
   the prepare reference. This can queue runtime suspend while the
   system suspend callback is deactivating the controller.

Fix this by only calling tegra_xudc_device_mode_off() if
current_device_mode is set when suspending.

Fixes: 49db427232fe ("usb: gadget: Add UDC driver for tegra XUSB device mode controller")
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/gadget/udc/tegra-xudc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index e24450bf9550..9d16cccedddd 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -4238,7 +4238,8 @@ static int __maybe_unused tegra_xudc_suspend(struct device *dev)
 
 	if (!pm_runtime_status_suspended(dev)) {
 		/* Forcibly disconnect before powergating. */
-		tegra_xudc_device_mode_off(xudc);
+		if (xudc->current_device_mode)
+			tegra_xudc_device_mode_off(xudc);
 		tegra_xudc_deactivate(xudc);
 	}
 

-- 
2.43.0

